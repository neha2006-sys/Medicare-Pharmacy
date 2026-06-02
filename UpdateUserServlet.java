import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.*;

public class UpdateUserServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        if (username == null) username = "";
        if (email == null) email = "";
        if (phone == null) phone = "";

        username = username.trim();
        email = email.trim();
        phone = phone.trim();

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            response.sendRedirect("userSettings.jsp?error=invalidEmail");
            return;
        }

        if (!phone.matches("^[0-9]{10}$")) {
            response.sendRedirect("userSettings.jsp?error=invalidPhone");
            return;
        }

        Connection conn = null;
        PreparedStatement checkPs = null;
        PreparedStatement updatePs = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/medicare_db",
                "root",
                "mysqlpass"
            );

            String checkSql = "SELECT id FROM users WHERE username = ? AND id <> ?";
            checkPs = conn.prepareStatement(checkSql);
            checkPs.setString(1, username);
            checkPs.setInt(2, userId);
            rs = checkPs.executeQuery();

            if (rs.next()) {
                response.sendRedirect("userSettings.jsp?error=exists");
                return;
            }

            String updateSql = "UPDATE users SET username=?, email=?, phone=? WHERE id=?";
            updatePs = conn.prepareStatement(updateSql);
            updatePs.setString(1, username);
            updatePs.setString(2, email);
            updatePs.setString(3, phone);
            updatePs.setInt(4, userId);

            int updated = updatePs.executeUpdate();

            if (updated > 0) {
                session.setAttribute("username", username);
                session.setAttribute("email", email);
                session.setAttribute("phone", phone);
                response.sendRedirect("userSettings.jsp?status=updated");
            } else {
                response.sendRedirect("userSettings.jsp?error=db");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("userSettings.jsp?error=db");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (checkPs != null) checkPs.close(); } catch (Exception e) {}
            try { if (updatePs != null) updatePs.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}