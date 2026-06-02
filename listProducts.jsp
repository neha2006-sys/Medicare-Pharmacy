<%@ page import="java.util.*" %>
<%
    List<Map<String,Object>> products = (List<Map<String,Object>>) request.getAttribute("products");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Product List</title>
</head>
<body>
<h2>Products</h2>
<a href="addProduct.jsp">Add New Product</a><br><br>
<table border="1" cellpadding="5">
<tr>
<th>ID</th><th>Name</th><th>Price</th><th>Stock</th><th>Badge</th><th>Prescription</th><th>Actions</th>
</tr>
<%
if (products != null && !products.isEmpty()) {
    for (Map<String,Object> p : products) {
%>
<tr>
<td><%= p.get("id") %></td>
<td><%= p.get("name") %></td>
<td><%= p.get("price") %></td>
<td><%= p.get("stock") %></td>
<td><%= p.get("badge") %></td>
<td><%= ((Integer)p.get("prescription_required") == 1 ? "Yes" : "No") %></td>
<td>
<a href="ProductServlet?action=edit&id=<%=p.get("id")%>">Edit</a>
<a href="ProductServlet?action=delete&id=<%=p.get("id")%>" onclick="return confirm('Are you sure?')">Delete</a>
</td>
</tr>
<%
    }
} else {
%>
<tr><td colspan="7">No products found.</td></tr>
<%
}
%>
</table>
</body>
</html>