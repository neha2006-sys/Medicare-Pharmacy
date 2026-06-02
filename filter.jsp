<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.xml.parsers.*, org.w3c.dom.*, java.io.*" %>
<%
String catParam = request.getParameter("cat");
String priceParam = request.getParameter("price");
String highlightParam = request.getParameter("highlight");

int highlight = -1;
if(highlightParam != null && !highlightParam.isEmpty()){
    try{ highlight = Integer.parseInt(highlightParam); } catch(Exception e){}
}

double maxPrice = Double.MAX_VALUE;
if(priceParam != null && !priceParam.isEmpty()){
    try{ maxPrice = Double.parseDouble(priceParam); } catch(Exception e){}
}

if(catParam == null || catParam.trim().isEmpty()){
    return;
}

int selectedCategory = Integer.parseInt(catParam);

// Load XML
String xmlFilePath = application.getRealPath("/WEB-INF/products.xml");
File xmlFile = new File(xmlFilePath);
DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
DocumentBuilder builder = factory.newDocumentBuilder();
Document doc = builder.parse(xmlFile);

NodeList products = doc.getElementsByTagName("product");

for(int i=0;i<products.getLength();i++){
    Element p = (Element)products.item(i);
    int catId = Integer.parseInt(p.getElementsByTagName("category").item(0).getTextContent());
    if(catId != selectedCategory) continue;

    int prodId = Integer.parseInt(p.getElementsByTagName("id").item(0).getTextContent());
    String name = p.getElementsByTagName("name").item(0).getTextContent();
    double price = Double.parseDouble(p.getElementsByTagName("price").item(0).getTextContent());
    String image = p.getElementsByTagName("image").item(0).getTextContent();

    if(price > maxPrice) continue;

    boolean isHighlight = (prodId == highlight);
%>

<div class="product-card <%= isHighlight ? "highlight" : "" %>">
    <img src="images/<%=image%>.png">
    <h4><%=name%></h4>
    <p>₹ <%=price%></p>
    <form action="cart.jsp" method="post">
        <input type="hidden" name="id" value="<%=prodId%>">
        <input type="hidden" name="name" value="<%=name%>">
        <input type="hidden" name="price" value="<%=price%>">
        <button type="submit">Add to Cart</button>
    </form>
</div>

<% } %>