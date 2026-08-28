/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Models;

import Entities.Orders;
import java.sql.*;
import java.util.*;
import java.math.BigDecimal;

public class OrdersDAO {

    private Connection conn;

    public OrdersDAO(Connection conn) {
        this.conn = conn;
    }

    // Lấy toàn bộ danh sách đơn hàng
    public List<Orders> getAllOrders() {
        List<Orders> list = new ArrayList<>();
        String sql = "SELECT * FROM Orders"; // tên bảng của bạn

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int orderId = rs.getInt("order_id");
                int userId = rs.getInt("user_id");
                String tel = rs.getString("tel");
                String address = rs.getString("address");
                String fullname = rs.getString("name");

                Timestamp orderDate = rs.getTimestamp("order_date");

                String status = rs.getString("status");
                Double total = rs.getDouble("total");

                Orders o = new Orders(orderId, userId, total, orderDate, fullname, tel, address, status);
                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    // Lấy thông tin 1 đơn hàng theo mã đơn hàng

    public Orders getOrdersById(int orderId) {
        Orders order = null;
        String sql = "SELECT * FROM Orders WHERE order_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                order = new Orders(
                        rs.getInt("order_id"),
                        rs.getInt("user_id"),
                        rs.getDouble("total"),
                        rs.getDate("order_date"),
                        rs.getString("name"),
                        rs.getString("tel"),
                        rs.getString("address"),
                        rs.getString("status")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return order;
    }

    // 🔍 Tìm đơn hàng theo tên người dùng (LIKE)
    public List<Orders> getOrdersByName(String name) throws SQLException {
        List<Orders> list = new ArrayList<>();
        String sql = "SELECT * FROM Orders WHERE name LIKE ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + name + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapOrders(rs));
            }
        }
        return list;
    }

    // 🔍 Tìm đơn hàng theo mã người dùng
    public List<Orders> getOrdersByUserId(int userId) throws SQLException {
        List<Orders> list = new ArrayList<>();
        String sql = "SELECT * FROM Orders WHERE user_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapOrders(rs));
            }
        }
        return list;
    }

    // 🧩 Hàm tiện ích để tạo đối tượng Orders từ ResultSet
    private Orders mapOrders(ResultSet rs) throws SQLException {
        return new Orders(
                rs.getInt("order_id"),
                rs.getInt("user_id"),
                rs.getDouble("total"),
                rs.getTimestamp("order_date"),
                rs.getString("name"),
                rs.getString("tel"),
                rs.getString("address"),
                rs.getString("status")
        );
    }

    public boolean updateOrder(int orderId, String name, String tel, String address, String dateStr, String status) {
        String sql = "UPDATE Orders SET name = ?, tel = ?, address = ?, order_date = ?, status = ? WHERE order_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, tel);
            ps.setString(3, address);
            ps.setString(4, dateStr);
            ps.setString(5, status);
            ps.setInt(6, orderId);

            int rows = ps.executeUpdate(); // số dòng bị ảnh hưởng
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteOrder(int orderId) {
        String sql = "DELETE FROM Orders WHERE order_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public void insertOrder(int userId, double total, String name, String tel, String address)
            throws Exception {

        String sql = """
            INSERT INTO Orders (user_id, total, order_date, name, tel, address, status)
            VALUES (?, ?, GETDATE(), ?, ?, ?, 'pending')
        """;

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, userId);
        ps.setDouble(2, total);
        ps.setString(3, name);
        ps.setString(4, tel);
        ps.setString(5, address);
        ps.executeUpdate();
    }
    public int insertorder(int userId, double total, String name, String tel, String address) throws SQLException {
        String sql = """
            INSERT INTO Orders (user_id, total, order_date, name, tel, address, status) 
            VALUES (?, ?, NOW(), ?, ?, ?, 'pending')
        """;

        PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
        ps.setInt(1, userId);
        ps.setDouble(2, total);
        ps.setString(3, name);
        ps.setString(4, tel);
        ps.setString(5, address);

        ps.executeUpdate();

        ResultSet rs = ps.getGeneratedKeys();
        if (rs.next()) {
            return rs.getInt(1); // trả về order_id
        }
        return 0;
    }
     public void updateStatus(int order_id, String status) {
        String sql = "UPDATE Orders SET status=? WHERE order_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, order_id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public int countAllOrders() {
    String sql = "SELECT COUNT(*) FROM Orders";
    try (PreparedStatement ps = conn.prepareStatement(sql)) {
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt(1);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return 0;
}

// 2. Lấy danh sách 10 đơn hàng theo trang
public List<Orders> getAllOrdersPaging(int page, int pageSize) {
    List<Orders> list = new ArrayList<>();
    // Sắp xếp giảm dần theo order_id để đơn mới nhất lên đầu
    String sql = "SELECT * FROM Orders ORDER BY order_id DESC LIMIT ? OFFSET ?"; 
    
    try (PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, pageSize);
        ps.setInt(2, (page - 1) * pageSize);
        
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(new Orders(
                rs.getInt("order_id"),
                rs.getInt("user_id"),
                rs.getDouble("total"),
                rs.getTimestamp("order_date"),
                rs.getString("name"),
                rs.getString("tel"),
                rs.getString("address"),
                rs.getString("status")
            ));
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
}
