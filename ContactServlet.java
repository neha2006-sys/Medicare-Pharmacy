import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class ContactServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RequestDispatcher rd = request.getRequestDispatcher("contact.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Contact Response - MediCare</title>");
        out.println("<style>");
        out.println("body {");
        out.println("    margin: 0;");
        out.println("    font-family: Arial, sans-serif;");
        out.println("    min-height: 100vh;");
        out.println("    display: flex;");
        out.println("    justify-content: center;");
        out.println("    align-items: center;");
        out.println("    background: linear-gradient(135deg, #0b2c6d, #5fa8c7, #d94f70);");
        out.println("}");
        out.println(".card {");
        out.println("    width: 90%;");
        out.println("    max-width: 500px;");
        out.println("    background: rgba(255,255,255,0.95);");
        out.println("    padding: 30px;");
        out.println("    border-radius: 15px;");
        out.println("    box-shadow: 0 8px 25px rgba(0,0,0,0.25);");
        out.println("    text-align: center;");
        out.println("}");
        out.println(".card h2 {");
        out.println("    color: #0b2c6d;");
        out.println("    margin-bottom: 20px;");
        out.println("}");
        out.println(".info {");
        out.println("    text-align: left;");
        out.println("    margin-top: 20px;");
        out.println("    background: #f8f9fa;");
        out.println("    padding: 15px;");
        out.println("    border-radius: 10px;");
        out.println("}");
        out.println(".info p {");
        out.println("    margin: 10px 0;");
        out.println("    color: #333;");
        out.println("    font-size: 15px;");
        out.println("}");
        out.println(".label {");
        out.println("    font-weight: bold;");
        out.println("    color: #d94f70;");
        out.println("}");
        out.println(".back-btn {");
        out.println("    display: inline-block;");
        out.println("    margin-top: 25px;");
        out.println("    padding: 12px 22px;");
        out.println("    background: linear-gradient(45deg, #123f8d, #c76c90);");
        out.println("    color: white;");
        out.println("    text-decoration: none;");
        out.println("    border-radius: 8px;");
        out.println("    font-weight: bold;");
        out.println("    transition: 0.3s;");
        out.println("}");
        out.println(".back-btn:hover {");
        out.println("    opacity: 0.9;");
        out.println("    transform: scale(1.05);");
        out.println("}");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");

        out.println("<div class='card'>");
        out.println("<h2> Thank you for contacting MediCare!</h2>");
        out.println("<p>We have received your message successfully.</p>");

        out.println("<div class='info'>");
        out.println("<p><span class='label'>Name:</span> " + name + "</p>");
        out.println("<p><span class='label'>Email:</span> " + email + "</p>");
        out.println("<p><span class='label'>Message:</span> " + message + "</p>");
        out.println("</div>");

        out.println("<a href='home.jsp' class='back-btn'> Back to home Page</a>");
        out.println("</div>");

        out.println("</body>");
        out.println("</html>");
    }
}