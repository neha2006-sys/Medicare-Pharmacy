import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

import java.io.IOException;
@WebServlet("/home")
public class HomeServlet extends HttpServlet{
    protected void doGet(HttpServletRequest request,HttpServletResponse response)
    throws ServletException,IOException
    {
        System.out.println("Home servlet is called");
        request.getRequestDispatcher("home.jsp").forward(request,response);
    }
}
