<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    Integer userId = (Integer) session.getAttribute("userId");

    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String username = "";
    String email = "";
    String phone = "";

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/medicare_db",
            "root",
            "mysqlpass"
        );

        String sql = "SELECT username, email, phone FROM users WHERE id = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, userId);
        rs = ps.executeQuery();

        if (rs.next()) {
            username = rs.getString("username");
            email = rs.getString("email");
            phone = rs.getString("phone");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }

    String status = request.getParameter("status");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Settings - MediCare</title>
<style>
*{margin:0;padding:0;box-sizing:border-box;font-family:Arial,sans-serif;}
body{
    background:linear-gradient(135deg,#8fa4b3,#0a3d62);
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:30px;
}
.settings-container{
    width:430px;
    background:rgba(255,255,255,0.94);
    border-radius:20px;
    box-shadow:0 20px 50px rgba(0,0,0,0.35);
    padding:35px;
}
h2{
    color:#0a3d62;
    text-align:center;
    margin-bottom:10px;
}
.subtitle{
    text-align:center;
    color:#666;
    margin-bottom:25px;
}
.message{
    padding:12px;
    border-radius:8px;
    margin-bottom:15px;
    text-align:center;
    font-weight:bold;
}
.success{
    background:#d4edda;
    color:#155724;
}
.error{
    background:#f8d7da;
    color:#721c24;
}
.profile-box{
    background:#f3f6fb;
    border-radius:15px;
    padding:20px;
}
.info-row{
    margin-bottom:16px;
}
.info-row label{
    display:block;
    font-weight:bold;
    color:#0a3d62;
    margin-bottom:6px;
}
.info-value{
    background:#fff;
    border:2px solid #d8d8d8;
    border-radius:10px;
    padding:12px;
}
.btn-group{
    display:flex;
    gap:12px;
    margin-top:18px;
}
.btn{
    flex:1;
    padding:12px;
    border:none;
    border-radius:10px;
    font-weight:bold;
    cursor:pointer;
}
.edit-btn{
    background:linear-gradient(135deg,#1e6bb8,#0a3d62);
    color:white;
}
.save-btn{
    background:linear-gradient(135deg,#20c997,#138d75);
    color:white;
}
.cancel-btn{
    background:#6c757d;
    color:white;
}
.edit-form{
    display:none;
    margin-top:20px;
}
.input-group{
    margin-bottom:16px;
}
.input-group label{
    display:block;
    margin-bottom:6px;
    color:#0a3d62;
    font-weight:bold;
}
.input-group input{
    width:100%;
    padding:12px;
    border:2px solid #d8d8d8;
    border-radius:10px;
    background:#f3f6fb;
}
.input-group input:focus{
    outline:none;
    border-color:#1e6bb8;
    background:#fff;
}
.back-link{
    display:block;
    margin-top:18px;
    text-align:center;
    color:#0a3d62;
    text-decoration:none;
    font-weight:bold;
}
.back-link:hover{
    text-decoration:underline;
}
</style>
</head>
<body>

<div class="settings-container">
    <h2>⚙️ User Settings</h2>
    <div class="subtitle">Your stored profile details</div>

    <% if ("updated".equals(status)) { %>
        <div class="message success">✅ Details updated successfully</div>
    <% } %>

    <% if ("invalidEmail".equals(error)) { %>
        <div class="message error">❌ Invalid email format</div>
    <% } else if ("invalidPhone".equals(error)) { %>
        <div class="message error">❌ Phone number must be 10 digits</div>
    <% } else if ("exists".equals(error)) { %>
        <div class="message error">❌ Username already exists</div>
    <% } else if ("db".equals(error)) { %>
        <div class="message error">❌ Database error</div>
    <% } %>

    <div id="viewBox" class="profile-box">
        <div class="info-row">
            <label>Username</label>
            <div class="info-value"><%= username %></div>
        </div>

        <div class="info-row">
            <label>Email</label>
            <div class="info-value"><%= email %></div>
        </div>

        <div class="info-row">
            <label>Phone</label>
            <div class="info-value"><%= phone %></div>
        </div>

        <div class="btn-group">
            <button type="button" class="btn edit-btn" onclick="showEditForm()">Update Details</button>
        </div>
    </div>

    <div id="editForm" class="edit-form">
        <form action="UpdateUserServlet" method="post">
            <div class="input-group">
                <label>Username</label>
                <input type="text" name="username" value="<%= username %>" required>
            </div>

            <div class="input-group">
                <label>Email</label>
                <input type="text" name="email" value="<%= email %>" required>
            </div>

            <div class="input-group">
                <label>Phone</label>
                <input type="text" name="phone" value="<%= phone %>" maxlength="10" required>
            </div>

            <div class="btn-group">
                <button type="submit" class="btn save-btn">Save Changes</button>
                <button type="button" class="btn cancel-btn" onclick="hideEditForm()">Cancel</button>
            </div>
        </form>
    </div>

    <a href="home.jsp" class="back-link">← Back to Home</a>
</div>

<script>
function showEditForm(){
    document.getElementById("viewBox").style.display = "none";
    document.getElementById("editForm").style.display = "block";
}
function hideEditForm(){
    document.getElementById("editForm").style.display = "none";
    document.getElementById("viewBox").style.display = "block";
}
</script>

</body>
</html>