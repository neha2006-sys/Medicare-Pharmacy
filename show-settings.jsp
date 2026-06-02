<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.medicare.util.DBConnection, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cart Settings from XML</title>
    <style>
        body { font-family: Arial; padding: 20px; }
        .settings-box { background: #f5f5f5; padding: 20px; border-radius: 10px; }
        h2 { color: #0a3d62; }
    </style>
</head>
<body>
    <h2>📋 Cart Settings Loaded from XML</h2>
    <div class="settings-box">
        <%
            try {
                Map<String, String> settings = DBConnection.getCartSettings(application);
                for (Map.Entry<String, String> entry : settings.entrySet()) {
                    out.println("<p><strong>" + entry.getKey() + ":</strong> " + entry.getValue() + "</p>");
                }
            } catch (Exception e) {
                out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
            }
        %>
    </div>
</body>
</html>