
<%
    String idStr = request.getParameter("id");
    if(idStr != null){
        int id = Integer.parseInt(idStr);
        ProductDAO.deleteProduct(id);
    }
    response.sendRedirect("listProducts.jsp");
%>