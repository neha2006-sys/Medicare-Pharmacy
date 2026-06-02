<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.xml.parsers.*, org.w3c.dom.*, java.io.*" %>
<%
String query = request.getParameter("query");
if(query == null || query.trim().isEmpty()){
    response.sendRedirect("categories.jsp");
    return;
}

// Load XML
String xmlFilePath = application.getRealPath("/WEB-INF/products.xml");
File xmlFile = new File(xmlFilePath);
if(!xmlFile.exists()){
    out.println("<p style='color:red;text-align:center;'>Products XML file not found!</p>");
    return;
}

DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
DocumentBuilder builder = factory.newDocumentBuilder();
Document doc = builder.parse(xmlFile);
NodeList products = doc.getElementsByTagName("product");

Integer categoryId = null;
Integer highlightId = null;

// Convert query to lowercase for case-insensitive matching
query = query.trim().toLowerCase();

for(int i = 0; i < products.getLength(); i++){
    Element p = (Element) products.item(i);
    String name = p.getElementsByTagName("name").item(0).getTextContent().toLowerCase();

    // Partial match
    if(name.contains(query)){
        categoryId = Integer.parseInt(p.getElementsByTagName("category").item(0).getTextContent());
        highlightId = Integer.parseInt(p.getElementsByTagName("id").item(0).getTextContent());
        break; // stop at first match
    }
}

if(categoryId == null){
    out.println("<p style='color:red;text-align:center;'>No product found matching '"+query+"'</p>");
    return;
}

// Redirect to category page with highlight
String redirectUrl = "category.jsp?cat=" + categoryId + "&highlight=" + highlightId;
response.sendRedirect(response.encodeRedirectURL(redirectUrl));
%>