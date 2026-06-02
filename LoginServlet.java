import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.ServletContext;
import javax.servlet.http.Cookie;

import java.io.IOException;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.net.URLEncoder;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String redirect = request.getParameter("redirect");

        if ("admin".equals(username) && "admin123".equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", true);
            session.setAttribute("role", "admin");
            session.setMaxInactiveInterval(30 * 60);
            response.sendRedirect("http://localhost/medicare/index.php");
            return;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/medicare_db",
                "root",
                "mysqlpass"
            );

            String sql = "SELECT id, username, login_count, last_login, email, phone FROM users WHERE username=? AND password=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);

            rs = pstmt.executeQuery();

            if (rs.next()) {
                int userId = rs.getInt("id");
                String dbUsername = rs.getString("username");
                int loginCount = rs.getInt("login_count");
                Timestamp lastLogin = rs.getTimestamp("last_login");
                String email = rs.getString("email");
                String phone = rs.getString("phone");

                SimpleDateFormat sdfDisplay = new SimpleDateFormat("dd-MM-yyyy hh:mm:ss a");
                SimpleDateFormat sdfCookie = new SimpleDateFormat("dd-MM-yyyy-HH-mm-ss");

                String currentTimeDisplay = sdfDisplay.format(new Date());
                String previousLoginTime = (lastLogin == null) ? "First-Login"
                        : sdfCookie.format(new Date(lastLogin.getTime()));

                HttpSession session = request.getSession();
                session.setAttribute("userId", userId);
                session.setAttribute("username", dbUsername);
                session.setAttribute("email", email);
                session.setAttribute("phone", phone);
                session.setAttribute("loggedIn", true);
                session.setAttribute("loginCount", loginCount + 1);
                session.setAttribute("lastLoginTime", currentTimeDisplay);
                session.setMaxInactiveInterval(30 * 60);

                ServletContext app = getServletContext();

                String previousLastUser = (String) app.getAttribute("lastUser");
                String previousLastTime = (String) app.getAttribute("lastLoginTime");

                if (previousLastUser == null) {
                    session.setAttribute("websiteDisplayUser", "None");
                    session.setAttribute("websiteDisplayTime", "Never");
                } else {
                    session.setAttribute("websiteDisplayUser", previousLastUser);
                    session.setAttribute("websiteDisplayTime", previousLastTime);
                }

                Integer totalVisits = (Integer) app.getAttribute("totalVisits");
                if (totalVisits == null) totalVisits = 0;
                totalVisits++;
                app.setAttribute("totalVisits", totalVisits);

                app.setAttribute("lastUser", dbUsername);
                app.setAttribute("lastLoginTime", currentTimeDisplay);

                Cookie nameCookie = new Cookie("user_name_" + dbUsername, dbUsername);
                nameCookie.setMaxAge(60 * 60 * 24 * 30);
                nameCookie.setPath("/");

                Cookie timeCookie = new Cookie("user_lastlogin_" + dbUsername, previousLoginTime);
                timeCookie.setMaxAge(60 * 60 * 24 * 30);
                timeCookie.setPath("/");

                Cookie countCookie = new Cookie("user_logincount_" + dbUsername, String.valueOf(loginCount + 1));
                countCookie.setMaxAge(60 * 60 * 24 * 30);
                countCookie.setPath("/");

                response.addCookie(nameCookie);
                response.addCookie(timeCookie);
                response.addCookie(countCookie);

                String updateSql = "UPDATE users SET login_count = login_count + 1, last_login = NOW() WHERE id = ?";
                PreparedStatement ps2 = conn.prepareStatement(updateSql);
                ps2.setInt(1, userId);
                ps2.executeUpdate();
                ps2.close();

                if (redirect != null && !redirect.isEmpty()) {
                    response.sendRedirect(redirect);
                } else {
                    response.sendRedirect("home.jsp");
                }

            } else {
                String errorRedirect = "login.jsp?error=invalid";
                if (redirect != null && !redirect.isEmpty()) {
                    errorRedirect += "&redirect=" + URLEncoder.encode(redirect, "UTF-8");
                }
                response.sendRedirect(errorRedirect);
            }

        } catch (Exception e) {
            e.printStackTrace();
            String errorRedirect = "login.jsp?error=db";
            if (redirect != null && !redirect.isEmpty()) {
                errorRedirect += "&redirect=" + URLEncoder.encode(redirect, "UTF-8");
            }
            response.sendRedirect(errorRedirect);
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}