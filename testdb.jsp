<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Test</title>
    <style>
        body { font-family: Arial; padding: 20px; }
        .success { color: green; }
        .error { color: red; }
    </style>
</head>
<body>
    <h2>Database Connection Test</h2>
    <%
    Connection conn = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/medicare_db", "root", "mysqlpass");
        out.println("<p class='success'>✅ Connected to database successfully!</p>");
        
        // Check if tables exist
        DatabaseMetaData meta = conn.getMetaData();
        ResultSet tables = meta.getTables(null, null, "categories", null);
        if (tables.next()) {
            out.println("<p class='success'>✅ Categories table exists</p>");
            
            // Count categories
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM categories");
            if (rs.next()) {
                int count = rs.getInt("count");
                out.println("<p>📊 Categories count: " + count + "</p>");
            }
            rs.close();
            stmt.close();
        } else {
            out.println("<p class='error'>❌ Categories table does not exist</p>");
        }
        
        tables = meta.getTables(null, null, "products", null);
        if (tables.next()) {
            out.println("<p class='success'>✅ Products table exists</p>");
            
            // Count products
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM products");
            if (rs.next()) {
                int count = rs.getInt("count");
                out.println("<p>📊 Products count: " + count + "</p>");
            }
            rs.close();
            stmt.close();
        } else {
            out.println("<p class='error'>❌ Products table does not exist</p>");
        }
        
    } catch (Exception e) {
        out.println("<p class='error'>❌ Error: " + e.getMessage() + "</p>");
        e.printStackTrace();
    } finally {
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
    %>
</body>
</html>