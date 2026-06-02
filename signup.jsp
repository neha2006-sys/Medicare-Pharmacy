<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up - MediCare</title>

<style>
*{margin:0;padding:0;box-sizing:border-box;font-family:Arial,sans-serif;}

body{
    background:linear-gradient(135deg,#8fa4b3,#0a3d62);
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
}

.main-container{
    display:flex;
    align-items:center;
    justify-content:center;
    padding:35px;
}

/* LEFT IMAGE */
.image-section img{
    height: 660px;
    border-radius:20px 0 0 20px;
    box-shadow:0 25px 60px rgba(0,0,0,0.6);
}

/* FORM */
.signup-container{
    background:rgba(255,255,255,0.92);
    padding:45px;
    border-radius:0 20px 20px 0;
    box-shadow:0 25px 60px rgba(0,0,0,0.4);
    width:420px;
}

h2{color:#0a3d62;text-align:center;margin-bottom:10px;}
.subtitle{text-align:center;color:#666;margin-bottom:25px;}

.input-group{margin-bottom:18px;}

label{display:block;margin-bottom:5px;font-weight:600;}

input{
    width:100%;
    padding:12px;
    border-radius:8px;
    border:2px solid #ddd;
    background:#f3f6fb;
}

input:focus{
    border-color:#1e6bb8;
    background:white;
}

/* BUTTON */
button{
    width:100%;
    padding:14px;
    background:linear-gradient(135deg,#1e6bb8,#0a3d62);
    color:white;
    border:none;
    border-radius:10px;
    font-weight:bold;
    cursor:pointer;
}

button:hover{transform:scale(1.03);}
.password-container{position:relative;}

.password-toggle{
    position:absolute;
    right:12px;
    top:50%;
    transform:translateY(-50%);
    cursor:pointer;
}

        
        .password-toggle:hover {
            color: #0a3d62;
        }
/* ERROR */
.error-message{
    background:#f8d7da;
    color:#721c24;
    padding:10px;
    border-radius:6px;
    margin-bottom:15px;
    text-align:center;
}

.links{text-align:center;margin-top:15px;}
.links a{color:#0a3d62;font-weight:bold;text-decoration:none;}
</style>
</head>

<body>

<div class="main-container">

<!-- IMAGE -->
<div class="image-section">
<img src="images/medical.jpeg">
</div>

<!-- FORM -->
<div class="signup-container">

<h2>Create Account</h2>
<div class="subtitle">Join MediCare</div>

<% if("exists".equals(error)){ %>
<div class="error-message">User already exists</div>
<% } else if("invalidEmail".equals(error)){ %>
<div class="error-message">Invalid Email</div>
<% } else if("invalidPhone".equals(error)){ %>
<div class="error-message">Phone must be 10 digits</div>
<% } else if("password".equals(error)){ %>
<div class="error-message">Passwords do not match</div>
<% } %>

<form method="post" action="signupServlet">

<div class="input-group">
<label>Username</label>
<input type="text" name="username"  required autocomplete="off">
</div>

<div class="input-group">
<label>Email</label>
<input type="email" name="email" required
pattern="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$">
</div>

<div class="input-group">
<label>Phone</label>
<input type="text" name="phone" required
pattern="[0-9]{10}" maxlength="10">
</div>

<div class="input-group">
<label>Password</label>
<div class="password-container">
<input type="password"
       name="password"
       id="password"
       required
       autocomplete="new-password">

<span class="password-toggle" onclick="togglePassword('password')">👁️</span>
</div>
<div class="input-group">
<label>Confirm Password</label>
<div class="password-container">
<input type="password"
       name="confirmPassword"
       id="confirmPassword"
       required
       autocomplete="new-password">

<span class="password-toggle" onclick="togglePassword('confirmPassword')">👁️</span>
</div>
</div>

<button type="submit">Sign Up</button>

</form>

<div class="links">
<p>Already have account? <a href="login.jsp">Login</a></p>
</div>

</div>
</div>
<script>
    
function togglePassword(id){
let field=document.getElementById(id);
field.type=field.type==="password"?"text":"password";
}

</script>
</body>
</html>