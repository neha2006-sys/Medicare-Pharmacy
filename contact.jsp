<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Contact Us - MediCare</title>

<style>
body{
    font-family: Arial, sans-serif;
    margin: 0;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #042160, #96b3b8, #dc2757);
    background-repeat: no-repeat;
    background-size: cover;
}

.container{
    width: 400px;
    padding: 30px;
    background: rgba(255,255,255,0.95);
    border-radius: 12px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.25);
}

input,textarea{
width:100%;
padding:10px;
margin-top:10px;
border-radius:6px;
border:1px solid #ccc;
}

button{
margin-top:15px;
padding:10px;
width:100%;
background:#103296;
color:white;
border:none;
border-radius:6px;
font-size:16px;
cursor:pointer;
}

button:hover{
background:#4982cd;
}
</style>
</head>

<body>

<div class="container">

<h2>Contact MediCare Pharmacy</h2>

<form action="ContactServlet" method="post">

<label>Name</label>
<input type="text" name="name" required>

<label>Email</label>
<input type="email" name="email" required>

<label>Message</label>
<textarea name="message" rows="5" required></textarea>

<button type="submit">Send Message</button>

</form>

</div>

</body>
</html>