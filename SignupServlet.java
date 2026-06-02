import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.*;

public class SignupServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        if (username == null) username = "";
        if (password == null) password = "";
        if (confirmPassword == null) confirmPassword = "";
        if (email == null) email = "";
        if (phone == null) phone = "";

        username = username.trim();
        email = email.trim();
        phone = phone.trim();

        if (!password.equals(confirmPassword)) {
            response.sendRedirect("signup.jsp?error=password");
            return;
        }

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            response.sendRedirect("signup.jsp?error=invalidEmail");
            return;
        }

        if (!phone.matches("^[0-9]{10}$")) {
            response.sendRedirect("signup.jsp?error=invalidPhone");
            return;
        }

        Connection conn = null;
        PreparedStatement checkPs = null;
        PreparedStatement insertPs = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/medicare_db",
                "root",
                "mysqlpass"
            );

            String checkSql = "SELECT id FROM users WHERE username = ?";
            checkPs = conn.prepareStatement(checkSql);
            checkPs.setString(1, username);
            rs = checkPs.executeQuery();

            if (rs.next()) {
                response.sendRedirect("signup.jsp?error=exists");
                return;
            }

            String insertSql = "INSERT INTO users (username, password, email, phone, login_count, created_at) VALUES (?, ?, ?, ?, 0, NOW())";
            insertPs = conn.prepareStatement(insertSql);
            insertPs.setString(1, username);
            insertPs.setString(2, password);
            insertPs.setString(3, email);
            insertPs.setString(4, phone);

            int result = insertPs.executeUpdate();

            if (result > 0) {
                HttpSession session = request.getSession();
                session.setAttribute("newUser", username);
                response.sendRedirect("login.jsp?signup=success");
            } else {
                response.sendRedirect("signup.jsp?error=db");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("signup.jsp?error=db");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (checkPs != null) checkPs.close(); } catch (Exception e) {}
            try { if (insertPs != null) insertPs.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}