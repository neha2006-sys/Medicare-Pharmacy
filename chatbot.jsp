<%@ page import="java.io.*" %>
<%@ page import="javax.xml.parsers.*" %>
<%@ page import="org.w3c.dom.*" %>

<%
String query = request.getParameter("msg");
String reply = "Sorry, medicine not found.";

if(query != null){

    query = query.toLowerCase();

    try{
        String path = application.getRealPath("/WEB-INF/products.xml");

        File file = new File(path);

        DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
        DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
        Document doc = dBuilder.parse(file);

        NodeList list = doc.getElementsByTagName("product");

        for(int i=0;i<list.getLength();i++){

            Element e = (Element) list.item(i);

            String name = e.getElementsByTagName("name").item(0).getTextContent().toLowerCase();
            String price = e.getElementsByTagName("price").item(0).getTextContent();
            String desc = e.getElementsByTagName("description").item(0).getTextContent();

            if(query.contains(name)){
                reply = name + " costs ₹" + price + ". Used for " + desc;
                break;
            }
        }

    }catch(Exception ex){
        reply = "Error reading medicine database.";
    }
}

out.print(reply);
%>