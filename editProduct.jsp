<%@ page import="java.util.*" %>
<%
    Map<String,Object> p = (Map<String,Object>) request.getAttribute("product");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Product</title>
</head>
<body>
<h2>Edit Product</h2>
<form action="ProductServlet" method="post">
    <input type="hidden" name="action" value="update">
    <input type="hidden" name="id" value="<%=p.get("id")%>">
    Price: <input type="number" step="0.01" name="price" value="<%=p.get("price")%>"><br>
    Stock: <input type="number" name="stock" value="<%=p.get("stock")%>"><br>
    Badge: <input type="text" name="badge" value="<%=p.get("badge")%>"><br>
    <input type="submit" value="Update Product">
</form>
<a href="ProductServlet?action=list">Back to list</a>
</body>
</html>