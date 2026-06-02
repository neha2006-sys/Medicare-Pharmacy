<%@ page import="java.sql.*" %>

<%

String cat=request.getParameter("cat");
String price=request.getParameter("price");

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/medicare_db",
"root",
"mysqlpass");

String sql="select * from products where category_id=?";

if(price!=null && !price.equals("")){
sql+=" and price<=?";
}

ps=con.prepareStatement(sql);

ps.setInt(1,Integer.parseInt(cat));

if(price!=null && !price.equals("")){
ps.setInt(2,Integer.parseInt(price));
}

rs=ps.executeQuery();

while(rs.next()){

%>

<div style="width:220px;border:1px solid #ccc;padding:10px;margin:10px;display:inline-block;text-align:center">

<img src="images/<%=rs.getString("image")%>.png" width="120">

<h4><%=rs.getString("name")%></h4>

<p>₹ <%=rs.getDouble("price")%></p>

<form action="addToCart.jsp" method="post">

<input type="hidden" name="id" value="<%=rs.getInt("id")%>">
<input type="hidden" name="name" value="<%=rs.getString("name")%>">
<input type="hidden" name="price" value="<%=rs.getDouble("price")%>">

<button type="submit">Add to Cart</button>

</form>

</div>

<%

}

}catch(Exception e){
out.println(e);
}

%>