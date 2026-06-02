import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Cookie;
import java.io.IOException;
import java.sql.*;
import java.net.URLEncoder;
import javax.servlet.annotation.WebServlet;

@WebServlet("/deleteAccountServlet")
public class DeleteAccountServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        HttpSession session = request.getSession(false);
        
        // Check if user is logged in using username instead
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String username = (String) session.getAttribute("username");
        String password = request.getParameter("password");
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            
            // First verify the password using username
            String verifySql = "SELECT id FROM users WHERE username = ? AND password = ?";
            pstmt = conn.prepareStatement(verifySql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                int userId = rs.getInt("id");
                
                // Password correct - delete account
                String deleteSql = "DELETE FROM users WHERE id = ?";
                pstmt = conn.prepareStatement(deleteSql);
                pstmt.setInt(1, userId);
                int deleted = pstmt.executeUpdate();
                
                if (deleted > 0) {
                    // Clear user-specific cookies
                    Cookie[] cookies = request.getCookies();
                    if (cookies != null) {
                        for (Cookie c : cookies) {
                            if (c.getName().startsWith("user_name_" + username) || 
                                c.getName().startsWith("user_lastlogin_" + username) ||
                                c.getName().startsWith("user_logincount_" + username)) {
                                c.setMaxAge(0);
                                c.setPath("/");
                                response.addCookie(c);
                            }
                        }
                    }
                    
                    // Invalidate session
                    session.invalidate();
                    
                    response.sendRedirect("home.jsp?status=accountdeleted&message=" + 
                                       URLEncoder.encode("Account deleted successfully", "UTF-8"));
                } else {
                    response.sendRedirect("home.jsp?status=deletefailed&message=" + 
                                       URLEncoder.encode("Failed to delete account", "UTF-8"));
                }
            } else {
                // Wrong password
                response.sendRedirect("home.jsp?status=wrongpassword");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home.jsp?status=deletefailed&message=" + 
                               URLEncoder.encode("Database error: " + e.getMessage(), "UTF-8"));
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}