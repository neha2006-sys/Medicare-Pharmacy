import java.io.IOException;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class ProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch(action) {
            case "list":
                List<Map<String,Object>> products = ProductDAO.getAllProducts();
                request.setAttribute("products", products);
                RequestDispatcher rd = request.getRequestDispatcher("listProducts.jsp");
                rd.forward(request, response);
                break;

            case "delete":
                int idDel = Integer.parseInt(request.getParameter("id"));
                ProductDAO.deleteProduct(idDel);
                response.sendRedirect("ProductServlet?action=list");
                break;

            case "edit":
                int idEdit = Integer.parseInt(request.getParameter("id"));
                Map<String,Object> prod = ProductDAO.getAllProducts().stream()
                        .filter(p -> ((Integer)p.get("id")) == idEdit)
                        .findFirst().orElse(null);
                request.setAttribute("product", prod);
                request.getRequestDispatcher("editProduct.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect("ProductServlet?action=list");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            try {
                int categoryId = Integer.parseInt(request.getParameter("category_id"));
                String name = request.getParameter("name");
                String desc = request.getParameter("description");
                double price = Double.parseDouble(request.getParameter("price"));
                int stock = Integer.parseInt(request.getParameter("stock"));
                String badge = request.getParameter("badge");
                int presc = Integer.parseInt(request.getParameter("prescription_required"));
                String image = request.getParameter("image");

                Map<String,Object> p = new HashMap<>();
                p.put("category_id", categoryId);
                p.put("name", name);
                p.put("description", desc);
                p.put("price", price);
                p.put("stock", stock);
                p.put("badge", badge);
                p.put("prescription_required", presc);
                p.put("image", image);

                ProductDAO.addProduct(p);

            } catch (Exception e) { e.printStackTrace(); }
            response.sendRedirect("ProductServlet?action=list");

        } else if ("update".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                double price = Double.parseDouble(request.getParameter("price"));
                int stock = Integer.parseInt(request.getParameter("stock"));
                String badge = request.getParameter("badge");

                ProductDAO.updatePrice(id, price);
                ProductDAO.updateStock(id, stock);
                ProductDAO.updateBadge(id, badge);

            } catch (Exception e) { e.printStackTrace(); }
            response.sendRedirect("ProductServlet?action=list");
        }
    }
}