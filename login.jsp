<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.net.URLDecoder" %>
<%
    String error = request.getParameter("error");
    String message = request.getParameter("message");
    String redirect = request.getParameter("redirect"); // Get redirect parameter
    
    if (message != null) {
        message = URLDecoder.decode(message, "UTF-8");
    }
%>
<%
String user = request.getParameter("username");
String pass = request.getParameter("password");

if("admin".equals(user) && "admin123".equals(pass)){
    session.setAttribute("admin","true");
    response.sendRedirect("catalog.jsp");
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - MediCare</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        
        body {
            background: linear-gradient(135deg, #8fa4b3,#0a3d62 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
       /* Layout for image + login form */
.main-container{
    display:flex;
    align-items:center;
    justify-content:center;
    gap:0;
}

/* Image section */
.image-section{
    display:flex;
    align-items:center;
}

.image-section img{
    height:520px;
    width:auto;
    border-radius:20px 0 0 20px;
    box-shadow:0 20px 50px rgba(0,0,0,0.6);
}

/* Login card */
.login-container{
    background:rgba(255,255,255,0.95);
    padding:45px;
    border-radius:0 20px 20px 0;
    box-shadow:0 20px 40px rgba(0,0,0,0.4);
    width:400px;
}
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        h2 {
            color: #0a3d62;
            margin-bottom: 10px;
            text-align: center;
            font-size: 28px;
        }
        
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 14px;
        }
        
        .input-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 600;
            font-size: 14px;
        }
        
        input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f9f9f9;
        }
        
        input:focus {
            border-color: #0a3d62;
            outline: none;
            box-shadow: 0 0 0 3px rgba(10,61,98,0.1);
            background: white;
        }
        
        /* Disable autofill background */
        input:-webkit-autofill,
        input:-webkit-autofill:hover,
        input:-webkit-autofill:focus,
        input:-webkit-autofill:active {
            -webkit-box-shadow: 0 0 0 30px #f9f9f9 inset !important;
            -webkit-text-fill-color: #333 !important;
            transition: background-color 5000s ease-in-out 0s;
        }
        
        .password-container {
            position: relative;
        }
        
        .password-toggle {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #666;
            font-size: 18px;
            user-select: none;
        }
        
        .password-toggle:hover {
            color: #0a3d62;
        }
        
        button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #0a3d62, #1e6bb8);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
        }
        
        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(10,61,98,0.3);
        }
        
        button:active {
            transform: translateY(0);
        }
        
        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            border-left: 5px solid #dc3545;
            animation: shake 0.5s ease;
        }
        
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            10%, 30%, 50%, 70%, 90% { transform: translateX(-5px); }
            20%, 40%, 60%, 80% { transform: translateX(5px); }
        }
        
        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            border-left: 5px solid #28a745;
        }
        
        .info-message {
            background: #d1ecf1;
            color: #0c5460;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            font-size: 14px;
            border-left: 5px solid #17a2b8;
        }
        
        .links {
            margin-top: 25px;
            text-align: center;
        }
        
        .links a {
            color: #0a3d62;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }
        
        .links a:hover {
            color: #1e6bb8;
            text-decoration: underline;
        }
        
        .back-home {
            display: inline-block;
            margin-top: 20px;
            color: #666;
            text-decoration: none;
            font-size: 14px;
            transition: color 0.3s;
        }
        
        .back-home:hover {
            color: #0a3d62;
        }
        
        .back-home:before {
            content: "← ";
            font-size: 16px;
        }
        
        .demo-credentials {
            background: #f8f9fa;
            padding: 12px;
            border-radius: 8px;
            font-size: 13px;
            color: #666;
            text-align: center;
            border: 1px dashed #0a3d62;
            margin-bottom: 20px;
        }
        
        .demo-credentials strong {
            color: #0a3d62;
        }
    </style>
</head>
<body>
    <div class="main-container">

    <div class="image-section">
        <img src="images/Fruta.jpeg" alt="Medical Image">
    </div>

    
    <div class="login-container">
        <h2>🔐 Welcome Back</h2>
        <div class="subtitle">Sign in to your MediCare account</div>
        
        <% if("invalid".equals(error)) { %>
            <div class="error-message">
                <strong>❌ Invalid username or password!</strong>
            </div>
        <% } else if("db".equals(error)) { %>
            <div class="error-message">
                <strong>❌ Database Connection Error!</strong><br>
                <%= message != null ? message : "Please try again later." %>
            </div>
        <% } %>
        
        <% if("success".equals(request.getParameter("registered"))) { %>
            <div class="success-message">
                <strong>✅ Registration Successful!</strong><br>
                Please login with your credentials.
            </div>
        <% } %>
        
        <!-- SINGLE FORM - FIXED -->
        <form method="post" action="loginServlet" id="loginForm" autocomplete="off">
            <!-- Hidden redirect field -->
            <input type="hidden" name="redirect" value="<%= redirect != null ? redirect : "" %>">
            
            <div class="input-group">
                <label>Username</label>
                <input type="text" name="username" id="username" 
                       placeholder="Enter your username" 
                       required autofocus
                       autocomplete="off">
            </div>
            
            <div class="input-group">
                <label>Password</label>
                <div class="password-container">
                    <input type="password" name="password" id="password" 
                           placeholder="Enter your password" 
                           required
                           autocomplete="new-password">
                    <span class="password-toggle" onclick="togglePassword()">👁️</span>
                </div>
            </div>
            
            <button type="submit">Sign In</button>
        </form>
        
        <div class="links">
            <p>Don't have an account? <a href="signup.jsp">Create Account</a></p>
            <a href="home.jsp" class="back-home">Back to Home</a>
        </div>
    </div>
    
    <script>
        // Toggle password visibility
        function togglePassword() {
            const passwordField = document.getElementById('password');
            const type = passwordField.type === 'password' ? 'text' : 'password';
            passwordField.type = type;
        }
        
        // Clear any autofilled values
        window.onload = function() {
            setTimeout(function() {
                document.getElementById('username').value = '';
                document.getElementById('password').value = '';
            }, 100);
        };
        
        // Auto-hide messages after 5 seconds
        /*setTimeout(function() {
            const messages = document.getElementsByClassName('error-message');
            const successMessages = document.getElementsByClassName('success-message');
            
            for(let msg of messages) {
                msg.style.transition = 'opacity 1s';
                msg.style.opacity = '0';
                setTimeout(() => msg.style.display = 'none', 1000);
            }
            
            for(let msg of successMessages) {
                msg.style.transition = 'opacity 1s';
                msg.style.opacity = '0';
                setTimeout(() => msg.style.display = 'none', 1000);
            }
        }, 5000);*/
    </script>
    </div>
</body>
</html>