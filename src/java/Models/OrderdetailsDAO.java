package Models;

import Entities.Orderdetails;
import java.sql.*;
import java.util.*;

public class OrderdetailsDAO {

    private final Connection conn;

    public OrderdetailsDAO(Connection conn) {
        this.conn = conn;
    }

    // 🔍 Lấy danh sách chi tiết sản phẩm của 1 đơn hàng (có kèm tên sản phẩm)
    public List<Map<String, Object>> getDetailsByOrderId(int orderId) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = """
            SELECT od.product_id,p.image, p.product_name, od.quantity, od.price, od.subtotal
            FROM Orderdetails od
            JOIN Products p ON od.product_id = p.product_id
            WHERE od.order_id = ?
        """;

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> item = new HashMap<>();
                item.put("image", rs.getString("image"));
                item.put("product_id", rs.getInt("product_id"));
                item.put("product_name", rs.getString("product_name")); // Lấy từ bảng Products
                item.put("quantity", rs.getInt("quantity"));
                item.put("price", rs.getDouble("price"));
                item.put("subtotal", rs.getDouble("subtotal"));
                list.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    // 🛠️ Cập nhật số lượng sản phẩm trong Orderdetails
    public boolean updateQuantity(int orderId, int productId, int newQuantity) {
        String sql = "UPDATE Orderdetails SET quantity = ?, subtotal = price * ? WHERE order_id = ? AND product_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, newQuantity);
            ps.setInt(2, newQuantity);
            ps.setInt(3, orderId);
            ps.setInt(4, productId);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                updateOrderTotal(orderId);
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // ❌ Xoá 1 sản phẩm khỏi chi tiết đơn hàng
    public boolean deleteDetail(int orderId, int productId) {
        String sql = "DELETE FROM Orderdetails WHERE order_id = ? AND product_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ps.setInt(2, productId);
            int rows = ps.executeUpdate();

            if (rows > 0) {
                updateOrderTotal(orderId);
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // 🔄 Cập nhật tổng tiền đơn hàng trong bảng Orders
    public void updateOrderTotal(int orderId) {
String sql = """
            UPDATE Orders
            SET total = (
                SELECT COALESCE(SUM(subtotal), 0)
                FROM Orderdetails
                WHERE order_id = ?
            )
            WHERE order_id = ?
        """;
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ps.setInt(2, orderId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean deleteAllByOrderId(int orderId) {
        String sql = "DELETE FROM Orderdetails WHERE order_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean addProductToOrder(int orderId, int productId, int quantity) {
        String sql = """
        INSERT INTO Orderdetails (order_id, product_id, quantity, price, subtotal)
        SELECT ?, ?, ?, p.price, p.price * ?
        FROM Products p
        WHERE p.product_id = ?
    """;
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ps.setInt(2, productId);
            ps.setInt(3, quantity);
            ps.setInt(4, quantity);
            ps.setInt(5, productId);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                updateOrderTotal(orderId);
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Orderdetails> getItemsByOrderId(int order_id) {
        List<Orderdetails> list = new ArrayList<>();
        String sql = "SELECT * FROM Orderdetails WHERE order_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, order_id);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Orderdetails item = new Orderdetails();
                item.setProduct_id(rs.getInt("product_id"));
                item.setQuantity(rs.getInt("quantity"));
                list.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

}