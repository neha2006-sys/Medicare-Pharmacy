<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Online Pharmacy - Sign Up</title>
    <style>
        body {
            font-family: Arial;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(to right, #b4b9bd, #0a3d62);
            margin: 0;
        }
        .box {
            background: #b4b9bd;
            padding: 40px;
            width: 380px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        .logo {
            text-align: center;
            color: #0a3d62;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 32px;
            margin-bottom: 10px;
        }

        .title {
            text-align: center;
            color: #0a3d62;
            font-size: 24px;
            margin-bottom: 25px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 15px;
            color: #0a3d62;
        }

        input {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background: #0a3d62;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: background 0.3s;
        }
        
        button:hover {
            background: #075985;
        }

        .checkbox-container {
            margin-top: 10px;
            display: flex;
            align-items: center;
            cursor: pointer;
        }
        
        .checkbox-container input {
            width: 18px;
            height: 18px;
            margin-right: 8px;
            margin-top: 0;
            cursor: pointer;
        }

        .last-login {
            margin-top: 15px;
            padding: 10px;
            background: #e6f2ff;
            border-radius: 5px;
            border-left: 4px solid #0a3d62;
            display: none;
        }
        
        .last-login.visible {
            display: block;
        }
        
        .last-login h4 {
            margin: 0 0 5px 0;
            color: #0a3d62;
            font-size: 14px;
        }
        
        .last-login p {
            margin: 0;
            font-size: 13px;
            color: #333;
        }

        .links {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
        }
        
        .links a {
            color: #0a3d62;
            text-decoration: none;
            font-weight: bold;
            margin: 0 5px;
        }
        
        .links a:hover {
            text-decoration: underline;
        }
        
        .success-message {
            margin-top: 15px;
            padding: 10px;
            background: #d4edda;
            color: #155724;
            border-radius: 5px;
            border-left: 4px solid #28a745;
            display: none;
            text-align: center;
        }
        
        .error-message {
            margin-top: 15px;
            padding: 10px;
            background: #f8d7da;
            color: #721c24;
            border-radius: 5px;
            border-left: 4px solid #dc3545;
            display: none;
            text-align: center;
        }
    </style>
</head>

<body>

<div class="box">
    <div class="logo">💊 MediCare</div>
    <div class="title">Sign Up</div>

    <!-- Messages -->
    <div class="success-message" id="successMessage"></div>
    <div class="error-message" id="errorMessage"></div>

    <!-- Last login info -->
    <div class="last-login" id="lastLoginInfo">
        <h4>Last Sign In:</h4>
        <p id="lastLoginTime"></p>
    </div>

    <label>Username</label>
    <input type="text" id="username" placeholder="Enter your username" autocomplete="username">

    <label>Password</label>
    <input type="password" id="password" placeholder="Enter your password" autocomplete="new-password">

    <div class="checkbox-container">
        <input type="checkbox" id="showPass" onclick="togglePassword()">
        <label for="showPass" style="color:#0a3d62; margin:0; cursor:pointer;">Show Password</label>
    </div>

    <button onclick="signup()">Sign Up</button>
    
    <div class="links">
        Already have an account? <a href="login.html">Login here</a>
        <br><br>
        <a href="index.jsp">← Back to Home</a>
    </div>
</div>

<script>
    // Initialize users array from localStorage
    let users = JSON.parse(localStorage.getItem("users")) || [];
    
    // Get current user from localStorage if exists
    let currentUser = localStorage.getItem("username");
    
    // Show last login info if user exists
    document.addEventListener("DOMContentLoaded", function() {
        // Try to focus on username field
        document.getElementById("username").focus();
        
        if (currentUser) {
            let lastLoginInfo = localStorage.getItem("lastLogin_" + currentUser);
            if (lastLoginInfo) {
                document.getElementById("lastLoginInfo").classList.add("visible");
                document.getElementById("lastLoginTime").textContent = lastLoginInfo;
                
                // Auto-fill username if user is returning
                document.getElementById("username").value = currentUser;
                document.getElementById("password").focus();
            }
        }
    });

    function togglePassword() {
        let passField = document.getElementById("password");
        let checkbox = document.getElementById("showPass");
        passField.type = checkbox.checked ? "text" : "password";
    }

    function showErrorMessage(message) {
        const errorDiv = document.getElementById("errorMessage");
        errorDiv.textContent = message;
        errorDiv.style.display = "block";
        document.getElementById("successMessage").style.display = "none";
        
        // Auto-hide after 5 seconds
        setTimeout(() => {
            errorDiv.style.display = "none";
        }, 5000);
    }

    function showSuccessMessage(message) {
        const successDiv = document.getElementById("successMessage");
        successDiv.textContent = message;
        successDiv.style.display = "block";
        document.getElementById("errorMessage").style.display = "none";
        
        // Auto-hide after 5 seconds
        setTimeout(() => {
            successDiv.style.display = "none";
        }, 5000);
    }

    function signup() {
        let username = document.getElementById("username").value.trim();
        let password = document.getElementById("password").value.trim();

        // Clear previous messages
        document.getElementById("errorMessage").style.display = "none";
        document.getElementById("successMessage").style.display = "none";

        // Validation
        if (username === "" || password === "") {
            showErrorMessage("All fields are required");
            return;
        }

        if (username.length < 3) {
            showErrorMessage("Username must be at least 3 characters");
            return;
        }

        if (password.length < 4) {
            showErrorMessage("Password must contain at least 4 characters");
            return;
        }

        // Check if user already exists
        for (let i = 0; i < users.length; i++) {
            if (users[i].username.toLowerCase() === username.toLowerCase()) {
                // User exists - update their last login time
                let currentDate = new Date();
                let loginTime = currentDate.toLocaleString('en-US', {
                    weekday: 'short',
                    year: 'numeric',
                    month: 'short',
                    day: 'numeric',
                    hour: '2-digit',
                    minute: '2-digit',
                    second: '2-digit'
                });
                
                // Update last login time for this user
                localStorage.setItem("lastLogin_" + username, loginTime);
                
                // Update current user
                localStorage.setItem("username", username);
                
                showSuccessMessage("Welcome back " + username + "! Redirecting to user details...");
                
                // Redirect after 2 seconds
                setTimeout(() => {
                    window.location.href = "details.html";
                }, 2000);
                return;
            }
        }

        // New user - create account
        let currentDate = new Date();
        let creationTime = currentDate.toLocaleString('en-US', {
            weekday: 'short',
            year: 'numeric',
            month: 'short',
            day: 'numeric',
            hour: '2-digit',
            minute: '2-digit',
            second: '2-digit'
        });
        
        let user = {
            username: username,
            password: password,
            created: creationTime
        };

        users.push(user);
        localStorage.setItem("users", JSON.stringify(users));
        
        // Set last login time for new user
        localStorage.setItem("lastLogin_" + username, creationTime);
        localStorage.setItem("username", username);
        
        showSuccessMessage("Account created successfully! Welcome to MediCare. Redirecting to user details...");
        
        // Redirect to details page after 2 seconds
        setTimeout(() => {
            window.location.href = "details.html";
        }, 2000);
    }
    
    // Clear last login info when username field changes
    document.getElementById("username").addEventListener('input', function() {
        let username = this.value.trim();
        if (username.toLowerCase() !== currentUser?.toLowerCase()) {
            document.getElementById("lastLoginInfo").classList.remove("visible");
        } else {
            let lastLoginInfo = localStorage.getItem("lastLogin_" + username);
            if (lastLoginInfo) {
                document.getElementById("lastLoginInfo").classList.add("visible");
                document.getElementById("lastLoginTime").textContent = lastLoginInfo;
            }
        }
    });
    
    // Allow signup on Enter key press
    document.getElementById("password").addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            signup();
        }
    });
</script>

</body>
</html>