<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.xml.parsers.*, org.w3c.dom.*, java.io.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Medicines</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">

<style>
/* BODY AND SCROLLBAR */
body{font-family:'Roboto', Arial, sans-serif;margin:0;padding:0;background:linear-gradient(135deg,#042160,#96b3b8,#dc2757);min-height:100vh;}
::-webkit-scrollbar{width:10px;}
::-webkit-scrollbar-track{background:#0f2027;}
::-webkit-scrollbar-thumb{background:#e7eeec;border-radius:10px;}
::-webkit-scrollbar-thumb:hover{background:#dfe4e3;}

/* CONTAINER */
.container{width:95%;max-width:1300px;margin:auto;padding-top:40px;}
h2{text-align:center;color:white;font-size:32px;margin-bottom:30px;letter-spacing:1px;}

/* FILTERS */
.filters{display:flex;justify-content:center;align-items:center;gap:15px;padding:15px;background:rgba(255,255,255,0.15);backdrop-filter:blur(10px);border-radius:12px;width:fit-content;margin:auto;margin-bottom:35px;}
.filters select{padding:10px 12px;border-radius:8px;border:none;font-size:15px;}
.filters select:hover{box-shadow:0 0 6px rgba(255,255,255,0.6);}
.filters button{padding:10px 20px;border:none;border-radius:8px;background:#3264e4;color:white;font-weight:600;cursor:pointer;transition:0.3s;}
.filters button:hover{background:#a1dada;transform:scale(1.05);}

/* PRODUCTS GRID */
#products{display:grid;grid-template-columns:repeat(auto-fill,minmax(240px,1fr));gap:30px;padding:20px;}
.product-card{background:white;border-radius:18px;padding:20px;text-align:center;box-shadow:0 10px 25px rgba(0,0,0,0.2);transition:all 0.3s ease;display:flex;flex-direction:column;justify-content:space-between;}
.product-card:hover{transform:translateY(-8px) scale(1.03);box-shadow:0 18px 30px rgba(0,0,0,0.35);background:#dd7b8f;}
.product-card img{width:140px;height:140px;object-fit:contain;margin:auto;margin-bottom:15px;transition:0.3s;}
.product-card:hover img{transform:scale(1.08);}
.product-card h4{font-size:18px;color:#2d3436;margin-bottom:5px;}
.product-card p{font-size:18px;font-weight:bold;color:#00b894;margin-bottom:15px;}
.product-card button{padding:10px;border:none;border-radius:10px;background:#51bfd5;color:white;font-weight:600;cursor:pointer;transition:0.3s;}
.product-card button:hover{background:#159ad8;box-shadow:0 0 10px rgba(9,132,227,0.7);}
.product-card.highlight{border:3px solid #ffd700;box-shadow:0 0 20px #ffd700;}

/* RESPONSIVE */
@media(max-width:768px){#products{grid-template-columns:repeat(auto-fill,minmax(180px,1fr));gap:20px;}.product-card img{width:110px;height:110px;}}
</style>

<script>
function filterProducts() {
    var priceEl = document.getElementById("price");
    var catEl = document.getElementById("cat");
    var highlightEl = document.getElementById("highlight");

    var price = priceEl ? priceEl.value : "";
    var cat = catEl ? catEl.value : "";
    var highlight = highlightEl ? highlightEl.value : "";

    var xhttp = new XMLHttpRequest();
    xhttp.onreadystatechange = function(){
        if(this.readyState == 4 && this.status == 200){
            document.getElementById("products").innerHTML = this.responseText;

            // Scroll to highlighted product if present
            var highlighted = document.querySelector(".highlight");
            if(highlighted) highlighted.scrollIntoView({behavior:'smooth', block:'center'});
        }
    };
    xhttp.open("GET","filter.jsp?price="+price+"&cat="+cat+"&highlight="+highlight,true);
    xhttp.send();
}

// Load products initially on page load
window.onload = filterProducts;
</script>

</head>
<body>

<div class="container">
<h2>Medicines</h2>

<div class="filters">
    <input type="hidden" id="cat" value="<%= request.getParameter("cat") != null ? request.getParameter("cat") : "" %>">
    <input type="hidden" id="highlight" value="<%= request.getParameter("highlight") != null ? request.getParameter("highlight") : "" %>">
    Price Filter:
    <select id="price">
        <option value="">All</option>
        <option value="50">Below 50</option>
        <option value="100">Below 100</option>
        <option value="200">Below 200</option>
    </select>
    <button onclick="filterProducts()">Apply</button>
</div>

<div id="products">
    <!-- Products will be loaded here via AJAX from filter.jsp -->
</div>

</div>
</body>
</html>