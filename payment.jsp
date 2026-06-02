<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%
String fullname=request.getParameter("fullname");
String email=request.getParameter("email");
String phone=request.getParameter("phone");
String address=request.getParameter("address");
String total=request.getParameter("total");
%>
<!DOCTYPE html>
<html>
<head>
<title>Payment</title>

<style>

body{
    margin:0;
    font-family:Arial;
    background:url("images/bg.jpg");
    background-size:cover;
}

/* main container */

.main{
    width:700px;
    margin:60px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 10px rgba(0,0,0,0.3);
}

/* payment icons */

.methods{
    display:flex;
    flex-wrap:wrap;
    justify-content:center;
    gap:20px;
    margin-bottom:30px;
}

.payment-option{
    border:2px solid transparent;
    padding:10px;
    cursor:pointer;
}

.payment-option img{
    width:100px;
    height:60px;
}

.payment-option:hover{
    border:2px solid #4CAF50;
}

.active{
    border:2px solid #2196F3;
}

.disabled{
    opacity:0.4;
    pointer-events:none;
}

/* form area */

.form-area{
    text-align:center;
}

input,select{
    width:80%;
    padding:8px;
    margin:8px;
}

button{
    padding:10px 20px;
    margin-top:10px;
    cursor:pointer;
}

#switchBtn{
    display:none;
    margin-top:20px;
}

</style>

</head>
<body>

<div class="main">

<h2 align="center">Select Payment Method</h2>

<div class="methods">

<div class="payment-option" onclick="selectMethod('card',this)">
<img src="images/card.png">
</div>

<div class="payment-option" onclick="selectMethod('paypal',this)">
<img src="images/paypal.png">
</div>

<div class="payment-option" onclick="selectMethod('gpay',this)">
<img src="images/gpay.png">
</div>

<div class="payment-option" onclick="selectMethod('upi',this)">
<img src="images/upi.png">
</div>

<div class="payment-option" onclick="selectMethod('bank',this)">
<img src="images/netbanking.png">
</div>

</div>

<!-- form area -->

<div class="form-area" id="formArea">

<p>Select a payment method above</p>

</div>

<center>
<button id="switchBtn" onclick="resetPayment()">Try Another Payment Method</button>
</center>

</div>


<script>

/* select payment */

function selectMethod(type,element){

let methods=document.querySelectorAll(".payment-option");

methods.forEach(function(m){

if(m!==element){
m.classList.add("disabled");
}

});

element.classList.add("active");

document.getElementById("switchBtn").style.display="block";

loadForm(type);

}


/* load form */

function loadForm(type){

let form="";

if(type==="card"){

form=`
<h3>Card Payment</h3>
<input id="cardNumber" placeholder="Card Number"><br>
<input id="cardName" placeholder="Name on Card"><br>
<input id="cardCVV" placeholder="CVV"><br>
<button onclick="validateCard()">Pay Now</button>
`;

}

if(type==="paypal"){

form=`
<h3>PayPal</h3>
<input id="paypalEmail" placeholder="PayPal Email"><br>
<button onclick="validatePaypal()">Pay Now</button>
`;

}

if(type==="gpay"){

form=`
<h3>GPay</h3>
<input id="gpayID" placeholder="GPay ID"><br>
<button onclick="validateGpay()">Pay Now</button>
`;

}

if(type==="upi"){

form=`
<h3>UPI</h3>
<input id="upiID" placeholder="UPI ID"><br>
<button onclick="validateUPI()">Pay Now</button>
`;

}

if(type==="bank"){

form=`
<h3>Net Banking</h3>
<select id="bankSelect">
<option value="">Select Bank</option>
<option>SBI</option>
<option>HDFC</option>
<option>ICICI</option>
</select><br>
<button onclick="validateBank()">Pay Now</button>
`;

}

document.getElementById("formArea").innerHTML=form;

}


/* reset */

function resetPayment(){

let methods=document.querySelectorAll(".payment-option");

methods.forEach(function(m){
m.classList.remove("disabled");
m.classList.remove("active");
});

document.getElementById("formArea").innerHTML="<p>Select a payment method above</p>";

document.getElementById("switchBtn").style.display="none";

}


/* validations */

function validateCard(){

let num=document.getElementById("cardNumber").value;

if(num===""){
alert("Enter card number");
return;
}

alert("Card Payment Successful");

}

function validatePaypal(){

let email=document.getElementById("paypalEmail").value;

if(email===""){
alert("Enter PayPal Email");
return;
}

alert("PayPal Payment Successful");

}

function validateGpay(){

let id=document.getElementById("gpayID").value;

if(id===""){
alert("Enter GPay ID");
return;
}

alert("GPay Payment Successful");

}

function validateUPI(){

let id=document.getElementById("upiID").value;

if(id===""){
alert("Enter UPI ID");
return;
}

alert("UPI Payment Successful");

}

function validateBank(){

let bank=document.getElementById("bankSelect").value;

if(bank===""){
alert("Select Bank");
return;
}

alert("NetBanking Payment Successful");

}

</script>

</body>
</html>