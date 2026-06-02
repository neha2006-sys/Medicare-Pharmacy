<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%

List<Map<String,Object>> cart =
(List<Map<String,Object>>)session.getAttribute("cart");

if(cart==null){
cart=new ArrayList<>();
}

/* ADD PRODUCT */

String id=request.getParameter("id");

if(id!=null){

String name=request.getParameter("name");
double price=Double.parseDouble(request.getParameter("price"));

boolean found=false;

for(Map item:cart){

if(item.get("id").equals(id)){

int qty=(int)item.get("qty");
item.put("qty",qty+1);
found=true;
break;

}

}

if(!found){

Map<String,Object> item=new HashMap<>();

item.put("id",id);
item.put("name",name);
item.put("price",price);
item.put("qty",1);

cart.add(item);

}

}

/* REMOVE ITEM */

String remove=request.getParameter("remove");

if(remove!=null){
cart.remove(Integer.parseInt(remove));
}

/* UPDATE QUANTITY */

String index=request.getParameter("index");
String qty=request.getParameter("qty");

if(index!=null && qty!=null){

int i=Integer.parseInt(index);
int q=Integer.parseInt(qty);

if(q<=0){
cart.remove(i);
}else{
cart.get(i).put("qty",q);
}

}

session.setAttribute("cart",cart);

%>

<!DOCTYPE html>
<html>
<head>

<title>My Cart</title>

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
width:70%;
margin:40px auto;
background:white;
padding:80px;
border-radius:20px;
box-shadow:0 0 10px rgba(0,0,0,0.1);
}

h2{
text-align:center;
margin-bottom:30px;
}

table{
width:100%;
border-collapse:collapse;
}

th{
background:#3d8dbc;
color:white;
padding:12px;
}

td{
text-align:center;
padding:10px;
border-bottom:1px solid #ddd;
}

.qtybtn{
padding:5px 10px;
border:none;
background:#28a745;
color:white;
cursor:pointer;
margin:2px;
}

.remove{
background:#e74c3c;
color:white;
border:none;
padding:6px 10px;
cursor:pointer;
border-radius:4px;
}

.total{
text-align:right;
font-size:22px;
font-weight:bold;
margin-top:20px;
}

.buybtn{
float:right;
margin-top:5px;
background:#28a745;
color:white;
padding:12px 20px;
border:none;
border-radius:5px;
cursor:pointer;
font-size:16px;
}

.empty{
text-align:center;
font-size:18px;
padding:30px;
}

</style>

</head>

<body>

<div class="container">

<h2>My Cart</h2>

<table>

<tr>
<th>Medicine</th>
<th>Price</th>
<th>Quantity</th>
<th>Total</th>
<th>Action</th>
</tr>

<%

double total=0;

if(cart.size()==0){

%>

<tr>
<td colspan="5" class="empty">Cart is empty</td>
</tr>

<%

}else{

for(int i=0;i<cart.size();i++){

Map item=cart.get(i);

String name=(String)item.get("name");
double price=(double)item.get("price");
int q=(int)item.get("qty");

double itemTotal=price*q;

total+=itemTotal;

%>

<tr>

<td><%=name%></td>

<td>₹ <%=price%></td>

<td>

<form method="post" action="cart.jsp" style="display:inline">

<input type="hidden" name="index" value="<%=i%>">
<input type="hidden" name="qty" value="<%=q-1%>">

<button class="qtybtn">-</button>

</form>

<%=q%>

<form method="post" action="cart.jsp" style="display:inline">

<input type="hidden" name="index" value="<%=i%>">
<input type="hidden" name="qty" value="<%=q+1%>">

<button class="qtybtn">+</button>

</form>

</td>

<td>₹ <%=itemTotal%></td>

<td>

<form method="post" action="cart.jsp">

<input type="hidden" name="remove" value="<%=i%>">

<button class="remove">Remove</button>

</form>

</td>

</tr>

<%

}

}

%>

</table>

<div class="total">

Total: ₹ <%=total%>

</div>

<%

if(cart.size()>0){

StringBuilder cartData=new StringBuilder();

for(int i=0;i<cart.size();i++){

Map item=cart.get(i);

cartData.append(item.get("name"))
.append("|")
.append(item.get("price"))
.append("|")
.append(item.get("qty"));

if(i<cart.size()-1){
cartData.append(",");
}

}

%>

<form action="http://localhost/medicare/checkout.php" method="post">

<input type="hidden" name="cart_data" value="<%=java.net.URLEncoder.encode(cartData.toString(),"UTF-8")%>">

<input type="hidden" name="total" value="<%=total%>">

<button class="buybtn">Buy Now</button>

</form>

<%

}

%>

</div>

</body>
</html>