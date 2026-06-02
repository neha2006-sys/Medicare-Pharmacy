import java.sql.*;
import java.util.*;

public class ProductDAO {

    private static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/medicare_db", "root", "mysqlpass"
        );
    }

    public static List<Map<String, Object>> getAllProducts() {
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM products WHERE is_deleted=0");
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> p = new HashMap<>();
                p.put("id", rs.getInt("id"));
                p.put("category_id", rs.getInt("category_id"));
                p.put("name", rs.getString("name"));
                p.put("description", rs.getString("description"));
                p.put("price", rs.getDouble("price"));
                p.put("image", rs.getString("image"));
                p.put("badge", rs.getString("badge"));
                p.put("stock", rs.getInt("stock"));
                p.put("prescription_required", rs.getInt("prescription_required"));
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public static void addProduct(Map<String,Object> p) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(
                "INSERT INTO products(category_id,name,description,price,stock,badge,prescription_required,image,is_deleted) VALUES(?,?,?,?,?,?,?,?,0)"
             )) {

            ps.setInt(1, (Integer)p.get("category_id"));
            ps.setString(2, (String)p.get("name"));
            ps.setString(3, (String)p.get("description"));
            ps.setDouble(4, (Double)p.get("price"));
            ps.setInt(5, (Integer)p.get("stock"));
            ps.setString(6, (String)p.get("badge"));
            ps.setInt(7, (Integer)p.get("prescription_required"));
            ps.setString(8, (String)p.get("image"));
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void deleteProduct(int id) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE products SET is_deleted=1 WHERE id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void updatePrice(int id, double price) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE products SET price=? WHERE id=?")) {
            ps.setDouble(1, price);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void updateStock(int id, int stock) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE products SET stock=? WHERE id=?")) {
            ps.setInt(1, stock);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void updateBadge(int id, String badge) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE products SET badge=? WHERE id=?")) {
            ps.setString(1, badge);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}