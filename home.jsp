<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.net.URLDecoder" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>

<%
    // ===== SESSION (Current user) =====
    String username = (String) session.getAttribute("username");
    Boolean loggedIn = (Boolean) session.getAttribute("loggedIn");
    Integer loginCount = (Integer) session.getAttribute("loginCount");
    String lastLoginTime = (String) session.getAttribute("lastLoginTime");
String sessionId = session.getId();;
    if (username == null) username = "Guest";
    if (loggedIn == null) loggedIn = false;
    if (loginCount == null) loginCount = 0;
    if (lastLoginTime == null) lastLoginTime = "Never";
    
    // ===== APPLICATION CONTEXT (Website-wide - shows MOST RECENT user after logout) =====
    String lastUserOverall = (String) application.getAttribute("lastUser");
    String lastLoginOverall = (String) application.getAttribute("lastLoginTime");
    Integer totalVisits = (Integer) application.getAttribute("totalVisits");
    
    if (lastUserOverall == null) lastUserOverall = "None";
    if (lastLoginOverall == null) lastLoginOverall = "Never";
    if (totalVisits == null) totalVisits = 0;
    
    // ===== FOR LOGGED IN USERS - Show PREVIOUS user during session =====
    String websiteDisplayUser = lastUserOverall;
    String websiteDisplayTime = lastLoginOverall;
    
    if (loggedIn) {
        String sessionDisplayUser = (String) session.getAttribute("websiteDisplayUser");
        String sessionDisplayTime = (String) session.getAttribute("websiteDisplayTime");
        
        if (sessionDisplayUser != null) {
            websiteDisplayUser = sessionDisplayUser;
            websiteDisplayTime = sessionDisplayTime;
        }
    }
    
    // Split date and time for website display
    String lastDate = "";
    String lastTime = "";
    if (websiteDisplayTime != null && !websiteDisplayTime.equals("Never")) {
        try {
            String[] parts = websiteDisplayTime.split(" ");
            if (parts.length >= 3) {
                lastDate = parts[0];
                lastTime = parts[1] + " " + parts[2];
            }
        } catch (Exception e) {}
    }
    
    // ===== COOKIE (Current user's personal data) =====
    String cookieUser = "";
    String cookieLast = "";
    String cookieCount = "0";
    String marqueeMessage = "";
    
    Cookie[] cookies = request.getCookies();
    if (cookies != null && loggedIn) {
        for (Cookie c : cookies) {
            String cookieName = c.getName();
            String cookieValue = c.getValue();
            
            if (cookieName.equals("user_name_" + username)) {
                cookieUser = cookieValue;
            }
            else if (cookieName.equals("user_lastlogin_" + username)) {
                try {
                    if (!"First-Login".equals(cookieValue)) {
                        SimpleDateFormat sdfCookie = new SimpleDateFormat("dd-MM-yyyy-HH-mm-ss");
                        SimpleDateFormat sdfDisplay = new SimpleDateFormat("dd-MM-yyyy hh:mm:ss a");
                        Date date = sdfCookie.parse(cookieValue);
                        cookieLast = sdfDisplay.format(date);
                    } else {
                        cookieLast = "First Login";
                    }
                } catch (Exception e) {
                    cookieLast = cookieValue;
                }
            }
            else if (cookieName.equals("user_logincount_" + username)) {
                cookieCount = cookieValue;
            }
        }
        marqueeMessage = "🍪 " + cookieUser + " | Last Login: " + cookieLast + " | Login Count: " + cookieCount + " 🍪";
    }
    
    // For welcome message after signup
    String newUsername = (String) session.getAttribute("newUser");
    boolean showWelcome = (newUsername != null && !newUsername.trim().isEmpty());
    if (showWelcome) {
        session.removeAttribute("newUser");
    }
    
    // For status messages
    String status = request.getParameter("status");
    String message = request.getParameter("message");
    if (message != null) {
        try {
            message = java.net.URLDecoder.decode(message, "UTF-8");
        } catch (Exception e) {}
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>MediCare Online Pharmacy</title>

<style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }

body { margin: 0; }
.overlay {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    justify-content: space-between; /* footer sticks bottom */
    background-image: url("images/homebg.png");
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
}

/* Top banner */
.top-banner {
    width: 100%;
    height: 100px;
    background:  #0a3d62;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 50px;
}
.logo { font-size: 24px; font-weight: bold; color: white; }
.auth { display: flex; align-items: center; }
.login-link { color: white; text-decoration: none; font-weight: bold; margin-right: 20px; font-size: 16px; }
.login-link:hover { text-decoration: underline; }
.signup-icon {
    width: 40px; height: 40px; background-color: white; color: #0a3d62;
    display: flex; align-items: center; justify-content: center;
    border-radius: 50%; font-size: 20px; text-decoration: none;
}
.signup-icon:hover { background-color: #eaf2f8; }

/* User Menu */
.user-menu {
    position: relative;
    display: inline-block;
}

.menu-btn {
    background: rgba(255,255,255,0.2);
    color: white;
    border: none;
    padding: 8px 15px;
    border-radius: 5px;
    cursor: pointer;
    font-size: 16px;
    display: flex;
    align-items: center;
    gap: 5px;
}

.menu-content {
    display: none;
    position: absolute;
    right: 0;
    background: white;
    min-width: 200px;
    box-shadow: 0 8px 16px rgba(0,0,0,0.2);
    border-radius: 5px;
    z-index: 1000;
}

.user-menu:hover .menu-content {
    display: block;
}

.menu-content a {
    color: #333;
    padding: 12px 16px;
    text-decoration: none;
    display: block;
    transition: background 0.3s;
}

.menu-content a:hover {
    background: #f0f0f0;
}

.menu-content .logout-link {
    color: #0a3d62;
    font-weight: bold;
}

.menu-content .logout-link:hover {
    background: #0a3d62;
    color: white;
}

.menu-divider {
    height: 1px;
    background: #e0e0e0;
    margin: 5px 0;
}
.search-bar{
    display:flex;
    align-items:center;
    justify-content:center;
}

.search-bar form{
    display:flex;
    align-items:center;
    gap:10px;
}

.search-bar input[type="text"]{
    padding:10px 14px;
    border-radius:8px;
    border:none;
    width:260px;
    font-size:15px;
}

.search-bar button{
    padding:10px 18px;
    border:none;
    border-radius:8px;
    background:#0e5c94;
    color:white;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.search-bar button:hover{
    background:#427da8;
}
.suggestions {
    position:absolute;
    background:white;
    width:250px;
    border:1px solid #ccc;
    border-top:none;
    max-height:200px;
    overflow-y:auto;
    display:none;
    z-index:1000;
}
.suggestion-item{
    padding:8px 10px;
    cursor:pointer;
}
.suggestion-item:hover{ background:#f0f0f0; }

.delete-link {
    color: #dc3545 !important;
}

.delete-link:hover {
    background: #dc3545 !important;
    color: white !important;
}

/* Status Messages */
.status-message {
    padding: 15px;
    margin: 10px 40px;
    border-radius: 5px;
    text-align: center;
    border-left: 5px solid;
    animation: slideDown 0.5s ease;
}

.status-success {
    background: #d4edda;
    color: #155724;
    border-left-color: #28a745;
}

.status-error {
    background: #f8d7da;
    color: #721c24;
    border-left-color: #dc3545;
}

@keyframes slideDown {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* Welcome Message */
.welcome-message {
    background: linear-gradient(135deg, #4ec5a7, #20c997);
    color: white;
    padding: 20px;
    margin: 20px 40px;
    border-radius: 10px;
    text-align: center;
    animation: slideDown 0.5s ease;
}

/* User Info Card */
.user-info-card {
    background: white;
    max-width: 500px;
    margin: 20px auto;
    padding: 20px;
    border-radius: 10px;
    border-left: 5px solid #0a3d62;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

.user-info-card h3 {
    color: #0a3d62;
    margin-bottom: 15px;
    border-bottom: 2px solid #f0f0f0;
    padding-bottom: 10px;
}

/* Cookie Marquee */
.cookie-marquee {
    background: linear-gradient(135deg, #54b3e3, #e63a5d);
    color: #f3f5fa;
    padding: 15px 0;
    font-size: 18px;
    font-weight: bold;
    border-top: 2px solid #fff;
    border-bottom: 2px solid #fff;
    box-shadow: 0 2px 10px rgba(0,0,0,0.2);
    margin: 20px 0;
    overflow: hidden;
    white-space: nowrap;
}

.marquee-track {
    display: inline-block;
    padding-left: 100%;
    white-space: nowrap;
    animation: moveMarquee 15s linear infinite;
}

@keyframes moveMarquee {
    0%   { transform: translateX(0); }
    100% { transform: translateX(-100%); }
}

/* Hero Section */
.hero { 
    padding: 30px 20px; 
    text-align: center; 
    flex: 1;
    min-height: 300px;
    display: flex;
    flex-direction: column;
    justify-content: center;  /* vertical center */
    align-items: center;      /* horizontal center */
    margin-top: -20px;
    min-height: calc(100vh - 100px); /* 100px = top banner height */
}
 
        
.hero h1 { font-size: 42px; color: #143d80; margin-bottom: 10px; }
.subtitle { font-size: 18px; color: #333; margin-top: 5px; }
.ads-container { display: flex; justify-content: center; gap: 40px; padding: 0 50px 20px 50px; flex-wrap: wrap; margin-top: 50px;}
.ad-box { background: white; width: 260px; padding: 15px; border-radius: 10px; text-align: center; box-shadow: 0 5px 12px rgba(0,0,0,0.2); transition: transform 0.3s; }
.ad-box:hover { transform: translateY(-5px); }
.ad-box img { width: 180px; height: 180px; border-radius: 8px; object-fit: cover; }
.buybutton { padding: 10px 20px; background-color: #143d80;
color: #FFFFFF;border-radius: 5px; cursor: pointer; }
.buybutton:hover { background-color: #4c5c93; }

.status-message {
    transition: opacity 1s ease;
}
.status-message.fade-out {
    opacity: 0;
}

/* Website Info Footer */
.website-info-footer {
    background: linear-gradient(135deg, #54b3e3, #e63a5d);
    color: #333;
    padding: 15px 30px;
    display: flex;
    justify-content: space-around;
    align-items: center;
    flex-wrap: wrap;
    gap: 20px;
    border-top: 3px solid #0a3d62;
    font-weight: bold;
}

.website-info-item {
    display: flex;
    align-items: center;
    gap: 10px;
}

.website-info-item .label {
    color: #333;
    font-size: 14px;
}

.website-info-item .value {
    background: white;
    color: #0a3d62;
    padding: 5px 15px;
    border-radius: 20px;
    font-size: 16px;
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}

.footer { 
    background: #0a3d62; 
    color:white; 
    text-align: center; 
    padding: 25px; 
    margin-top: auto;
}

/* Delete Modal */
.modal {
    display: none;
    position: fixed;
    z-index: 2000;
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0,0,0,0.5);
}

.modal-content {
    background: white;
    margin: 15% auto;
    padding: 30px;
    border-radius: 10px;
    width: 90%;
    max-width: 400px;
    box-shadow: 0 5px 30px rgba(0,0,0,0.3);
    animation: modalSlide 0.3s ease;
}

@keyframes modalSlide {
    from {
        opacity: 0;
        transform: translateY(-50px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.modal-content h3 {
    color: #0a3d62;
    margin-bottom: 15px;
}

.modal-content .warning {
    background: #fff3cd;
    color: #856404;
    padding: 15px;
    border-radius: 5px;
    margin: 15px 0;
    border-left: 5px solid #ffc107;
}

.modal-content input {
    width: 100%;
    padding: 12px;
    margin: 15px 0;
    border: 2px solid #e0e0e0;
    border-radius: 5px;
    font-size: 16px;
}

.modal-content input:focus {
    border-color: #dc3545;
    outline: none;
}

.modal-buttons {
    display: flex;
    gap: 10px;
    margin-top: 20px;
}

.modal-buttons button {
    flex: 1;
    padding: 12px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-weight: bold;
    font-size: 16px;
}
.browse-btn {
    display: inline-block;
    padding: 12px 25px;
    margin-top: 20px;
    background:linear-gradient(45deg,#12648d,#c76c90);
    color: white;
    font-weight: bold;
    font-size: 18px;
    gap:20px;
    border-radius: 10px;
    text-decoration: none;
    transition: background 0.3s, transform 0.3s;
}

.browse-btn:hover {
   transform:scale(1.05);
box-shadow:0 0 15px #e7e9eb,0 0 30px #2caaaa;
}

.cancel-btn {
    background: #6c757d;
    color: white;
}

.cancel-btn:hover {
    background: #5a6268;
}

.delete-btn {
    background: #dc3545;
    color: white;
}

.delete-btn:hover {
    background: #c82333;
}

/* Main content wrapper */
.main-content {
    flex: 1;
}
/* Search Suggestion Styles */
.suggestion-item {
    padding: 12px 20px;
    border-bottom: 1px solid #eee;
    cursor: pointer;
    display: flex;
    align-items: center;
    gap: 15px;
    transition: background 0.2s;
}

.suggestion-item:hover {
    background: #f8f9fa;
}

.suggestion-item img {
    width: 40px;
    height: 40px;
    object-fit: contain;
    background: #f0f0f0;
    border-radius: 5px;
}

.suggestion-info {
    flex: 1;
}

.suggestion-name {
    font-weight: bold;
    color: #0a3d62;
    display: flex;
    align-items: center;
    gap: 10px;
    flex-wrap: wrap;
}

.suggestion-category {
    font-size: 11px;
    color: #666;
    background: #e9ecef;
    padding: 2px 8px;
    border-radius: 12px;
}

.suggestion-price {
    color: #28a745;
    font-weight: bold;
    margin-top: 3px;
    font-size: 14px;
}

.match-indicator {
    background: #28a745;
    color: white;
    font-size: 10px;
    padding: 2px 8px;
    border-radius: 12px;
}

.highlight {
    background: #fff3cd;
    font-weight: bold;
}

   



.no-results {
    padding: 20px;
    text-align: center;
    color: #666;
}
</style>
</head>
<body>

<div class="overlay">

<!-- Top Banner -->
<header class="top-banner">
    <div class="logo">💊 MediCare</div>
  


    <div class="auth">
        <% if (loggedIn) { %>
            <span style="color: white; margin-right: 15px;">👋 Welcome, <%= username %></span>
            
            <!-- User Menu Dropdown -->
            <div class="user-menu">
                <button class="menu-btn">▼</button>
                <div class="menu-content">
    <a href="userSettings.jsp">⚙️ User Settings</a>
    <div class="menu-divider"></div>
    <a href="#" onclick="showDeleteModal()" class="delete-link">🗑️ Delete Account</a>
    <a href="logoutServlet" class="logout-link">🚪 Sign Out</a>
</div>
            </div>
        <% } else { %>
            <a href="login.jsp" class="login-link">Sign In</a>
            <a href="signup.jsp" class="signup-icon" title="Create Account">👤</a>
        <% } %>
    </div>
</header>

<!-- Welcome Message for New Users -->
<% if (showWelcome) { %>
    <div class="welcome-message">
        <h2>🎉 Welcome to MediCare, <%= newUsername %>!</h2>
        <p>Your account has been created successfully. Please login to continue.</p>
    </div>
<% } %>

<!-- Status Messages -->
<% if ("accountdeleted".equals(status)) { %>
    <div id="statusMessage" class="status-message status-success">
        <strong>✅ <%= message != null ? message : "Account Deleted Successfully!" %></strong>
    </div>
<% } else if ("deletefailed".equals(status)) { %>
    <div id="statusMessage" class="status-message status-error">
        <strong>❌ <%= message != null ? message : "Failed to delete account!" %></strong>
    </div>
<% } else if ("wrongpassword".equals(status)) { %>
    <div id="statusMessage" class="status-message status-error">
        <strong>❌ Incorrect password!</strong>
    </div>
<% } %>

<!-- Cookie Marquee (only when logged in) -->
<% if (loggedIn) { %>
<div class="cookie-marquee">
    <div class="marquee-track">
        🍪 Welcome <strong><%= cookieUser %></strong>
        | Session ID: <strong><%= sessionId %></strong>
        | Last Login: <strong><%= cookieLast %></strong>
        | Login Count: <strong><%= cookieCount %></strong>
        | Cookie expires in 30 days 🍪
    </div>
</div>
<% } %>

<section class="hero">
    <h1>Your Trusted Online Pharmacy</h1>
    <div class="search-bar">
<form action="search.jsp" method="get">
<input type="text" id="search" name="query" placeholder="Search products...">
<button type="submit">Search</button>
</form>
</div>
    <!-- Search Box -->
   <a href="categories.jsp" class="browse-btn">Browse Products</a>
<div class="ads-container" id="adsContainer"></div>
    </div>

<!-- Rotating Products -->


<!-- Website Info Footer (near footer) -->
<div class="website-info-footer">
    <div class="website-info-item">
        <span class="label">📊 Last User:</span>
        <span class="value"><%= websiteDisplayUser %></span>
    </div>
    <div class="website-info-item">
        <span class="label">📅 Date:</span>
        <span class="value"><%= lastDate %></span>
    </div>
    <div class="website-info-item">
        <span class="label">⏰ Time:</span>
        <span class="value"><%= lastTime %></span>
    </div>
    <div class="website-info-item">
        <span class="label">👥 Total Visits:</span>
        <span class="value"><%= totalVisits %></span>
    </div>
</div>

<!-- Footer -->
<div class="footer">
    <div style="margin-bottom: 10px;">
        <a href="category.jsp" style="color: white; margin: 0 10px;">Products</a> |
        <a href="contact.jsp" style="color: white; margin: 0 10px;">Contact</a>
    </div>
    © 2026 Online Pharmacy | Stay Healthy 💙
</div>

<!-- SINGLE DELETE MODAL -->

<!-- SINGLE DELETE MODAL -->
<div id="deleteModal" class="modal">
    <div class="modal-content">
        <h3>🗑️ Delete Account</h3>
        <p>Are you sure you want to permanently delete your account?</p>
        <div class="warning">
            ⚠️ This action CANNOT be undone! All your data will be permanently lost.
        </div>
        
        <form id="deleteForm" method="post" action="deleteAccountServlet">
            <input type="password" name="password" placeholder="Enter your password to confirm" required>
            <div class="modal-buttons">
                <button type="button" onclick="hideDeleteModal()" class="cancel-btn">Cancel</button>
                <button type="submit" class="delete-btn">Permanently Delete</button>
            </div>
        </form>
    </div>
</div>

<script>
// Products data for rotation
const products = [
    {name:"Paracetamol", desc:"Fever & Pain Relief", price:25, img:"paracetamol"},
    {name:"Cough Syrup", desc:"Instant Cough Relief", price:120, img:"coughsyrup"},
    {name:"Vitamin Tablets", desc:"Boost Immunity", price:199, img:"vitamin"},
    {name:"Himalaya Koflet", desc:"Soothes Throat", price:50, img:"koflet"},
    {name:"Pan 40", desc:"Stomach Relief", price:60, img:"pan"},
    {name:"Vicks VapoRub", desc:"Chest Congestion", price:150, img:"vicks"},
    {name:"Cetirizine", desc:"Allergy Relief", price:30, img:"cetirizine"},
    {name:"Volini Spray", desc:"Muscle Pain Relief", price:180, img:"volini"},
    {name:"Aspirin", desc:"Mild Pain & Fever", price:35, img:"aspirin"}
];

let currentIndex = 0;
let rotationInterval;

function showProducts() {
    const container = document.getElementById('adsContainer');
    if (!container) return;
    
    container.innerHTML = '';

    for (let i = 0; i < 3; i++) {
        const prod = products[(currentIndex + i) % products.length];
        const box = document.createElement('div');
        box.className = "ad-box";

        const img = document.createElement('img');
        img.src = 'images/' + prod.img + '.png';
        img.alt = prod.name;
        img.onerror = function() { this.src = 'images/default.png'; };

        const title = document.createElement('h3');
        title.innerText = prod.name;

        const desc = document.createElement('p');
        desc.innerText = prod.desc;

        const price = document.createElement('p');
        price.innerHTML = "<b>₹" + prod.price + "</b>";

        const btn = document.createElement('button');
        btn.className = "buybutton";
        btn.innerText = "Buy Now";
        btn.onclick = () => alert("✓ Added to cart:\n" + prod.name + "\nPrice: ₹" + prod.price);

        box.appendChild(img);
        box.appendChild(title);
        box.appendChild(desc);
        box.appendChild(price);
        box.appendChild(btn);

        container.appendChild(box);
    }

    currentIndex = (currentIndex + 3) % products.length;
}

// Modal functions
function showDeleteModal() {
    document.getElementById('deleteModal').style.display = 'block';
}

function hideDeleteModal() {
    document.getElementById('deleteModal').style.display = 'none';
}

// Close modal if clicked outside
window.onclick = function(event) {
    var modal = document.getElementById('deleteModal');
    if (event.target == modal) {
        modal.style.display = 'none';
    }
}

// Start rotation
document.addEventListener("DOMContentLoaded", function() {
    showProducts();
    rotationInterval = setInterval(showProducts, 3000);
    
    const container = document.getElementById('adsContainer');
    if (container) {
        container.addEventListener('mouseenter', () => clearInterval(rotationInterval));
        container.addEventListener('mouseleave', () => {
            rotationInterval = setInterval(showProducts, 3000);
        });
    }
});
</script>

<script>
    function searchProducts() {
    var query = document.getElementById("search").value.trim();
    if(query === "") return; // Optional: show all or do nothing if empty

    var xhttp = new XMLHttpRequest();
    xhttp.onreadystatechange = function() {
        if(this.readyState === 4 && this.status === 200) {
            document.getElementById("search-results").innerHTML = this.responseText;
        }
    };
    xhttp.open("GET", "search.jsp?query=" + encodeURIComponent(query), true);
    xhttp.send();
}
document.addEventListener('DOMContentLoaded', function() {
    // Auto-hide with fade effect after 5 seconds
    setTimeout(function() {
        var statusMsg = document.getElementById('statusMessage');
        if (statusMsg) {
            statusMsg.classList.add('fade-out');
            setTimeout(function() {
                statusMsg.style.display = 'none';
            }, 1000);
        }
    }, 5000);
});
// ========== HOME PAGE SEARCH FUNCTIONALITY ==========
const homeSearchInput = document.getElementById('homeSearchInput');
const homeSearchButton = document.getElementById('homeSearchButton');
const homeSuggestionsBox = document.getElementById('homeSuggestionsBox');

homeSearchInput.addEventListener('input', function(){
    const query = this.value.trim();
    if(query.length < 2){
        homeSuggestionsBox.style.display='none';
        return;
    }
    // Fetch suggestions from your database via AJAX
    fetch('search-api.jsp?q=' + encodeURIComponent(query))
        .then(res => res.json())
        .then(data => {
            if(data.length===0){
                homeSuggestionsBox.innerHTML='<div class="suggestion-item">No results</div>';
            } else {
                homeSuggestionsBox.innerHTML = '';
                data.forEach(item => {
                    const div = document.createElement('div');
                    div.className='suggestion-item';
                    div.innerText = item.name + ' (' + item.category + ')';
                    div.onclick = () => {
                        homeSearchInput.value = item.name;
                        homeSuggestionsBox.style.display='none';
                        performHomeSearch(item);
                    };
                    homeSuggestionsBox.appendChild(div);
                });
            }
            homeSuggestionsBox.style.display='block';
        })
        .catch(e => console.error(e));
});

// Hide suggestions on click outside
document.addEventListener('click', function(e){
    if(!homeSearchInput.contains(e.target) && !homeSuggestionsBox.contains(e.target)){
        homeSuggestionsBox.style.display='none';
    }
});

homeSearchButton.addEventListener('click', performHomeSearch);

function performHomeSearch(item=null){
    const query = homeSearchInput.value.trim();
    if(query.length===0){
        alert('Enter product name!');
        return;
    }
    // Redirect to category.jsp with search highlight
    let catId = item ? item.category_id : 1; // default category if unknown
    window.location.href = 'category.jsp?cat=' + catId + '&search=' + encodeURIComponent(query);
}
      
function toggleChatbot(){
    let box = document.getElementById("chatbot-box");
    box.style.display = box.style.display === "none" ? "block" : "none";
}

function handleChat(e){
    if(e.key === "Enter"){
        let input = document.getElementById("chat-input");
        let msg = input.value.toLowerCase();
        input.value = "";

        addMessage("You", msg);
        botReply(msg);
    }
}

function addMessage(sender, text){
    let body = document.getElementById("chat-body");
    body.innerHTML += "<p><b>"+sender+":</b> "+text+"</p>";
    body.scrollTop = body.scrollHeight;
}

function botReply(msg){

    fetch("chat.jsp?msg=" + encodeURIComponent(msg))
    .then(res => res.text())
    .then(data => {
        addMessage("Bot", data);
    })
    .catch(() => addMessage("Bot","Server error"));
}
</script>

<!-- CHATBOT BUTTON -->
<div id="chatbot-btn" onclick="toggleChat()">💬</div>

<!-- CHATBOX -->
<div id="chatbox">
    <div id="chat-header">
        MediCare Assistant 🤖
        <span onclick="toggleChat()">✖</span>
    </div>

    <div id="chat-messages"></div>

    <div id="chat-input">
        <input type="text" id="msg" placeholder="Type message..." onkeypress="enterSend(event)">
        <button onclick="sendMsg()">Send</button>
    </div>
</div>

<style>
/* FLOAT BUTTON */
#chatbot-btn{
    position:fixed;
    bottom:25px;
    right:25px;
    background:#00b894;
    color:white;
    width:60px;
    height:60px;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:26px;
    cursor:pointer;
    box-shadow:0 6px 20px rgba(0,0,0,0.3);
}

/* CHATBOX */
#chatbox{
    position:fixed;
    bottom:100px;
    right:25px;
    width:320px;
    height:420px;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(15px);
    border-radius:18px;
    box-shadow:0 10px 40px rgba(0,0,0,0.4);
    display:none;
    flex-direction:column;
    overflow:hidden;
}

/* HEADER */
#chat-header{
    background:linear-gradient(45deg,#00b894,#df5286);
    color:white;
    padding:12px;
    font-weight:bold;
    display:flex;
    justify-content:space-between;
}

/* MESSAGES */
#chat-messages{
    flex:1;
    padding:12px;
    overflow-y:auto;
    font-size:14px;
}

/* USER MSG */
.user{
    background:#d45881;
    color:white;
    padding:8px 12px;
    border-radius:12px;
    margin:6px 0;
    text-align:right;
}

/* BOT MSG */
.bot{
    background:white;
    color:black;
    padding:8px 12px;
    border-radius:12px;
    margin:6px 0;
}

/* INPUT */
#chat-input{
    display:flex;
    border-top:1px solid #ccc;
}

#chat-input input{
    flex:1;
    padding:10px;
    border:none;
    outline:none;
}

#chat-input button{
    background:#00b894;
    color:white;
    border:none;
    padding:10px 15px;
    cursor:pointer;
}
</style>

<script>
function toggleChat(){
    let box = document.getElementById("chatbox");
    box.style.display = box.style.display === "flex" ? "none" : "flex";
}

function sendMsg(){
    let msg = document.getElementById("msg").value;
    if(msg.trim() === "") return;

    let chat = document.getElementById("chat-messages");

    chat.innerHTML += "<div class='user'>"+msg+"</div>";

    fetch("chat.jsp?msg=" + msg)
    .then(res => res.text())
    .then(data=>{
        chat.innerHTML += "<div class='bot'>"+data+"</div>";
        chat.scrollTop = chat.scrollHeight;
    });

    document.getElementById("msg").value="";
}

function enterSend(e){
    if(e.key === "Enter") sendMsg();
}
</script>
</body>
</html>

