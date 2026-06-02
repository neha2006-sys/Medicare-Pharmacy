<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%

int id = Integer.parseInt(request.getParameter("id"));
String name = request.getParameter("name");
double price = Double.parseDouble(request.getParameter("price"));

List<Map<String,Object>> cart =
(List<Map<String,Object>>)session.getAttribute("cart");

if(cart == null){
    cart = new ArrayList<>();
}

boolean found=false;

for(Map<String,Object> item:cart){

    if((int)item.get("id")==id){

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

session.setAttribute("cart",cart);

response.sendRedirect("cart.jsp");

%>