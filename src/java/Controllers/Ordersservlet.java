package Controllers;

import Entities.Orders;
import Entities.Products;
import Models.ConnectionDB;
import Models.OrdersDAO;
import Models.OrderdetailsDAO;
import Models.ProductsDAO; // ✅ Cần import ProductsDAO
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet(name = "Ordersservlet", urlPatterns = {"/Ordersservlet"})
public class Ordersservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try (Connection conn = ConnectionDB.getConnection()) {
            OrdersDAO odao = new OrdersDAO(conn);
            OrderdetailsDAO oddao = new OrderdetailsDAO(conn);

            switch (action) {

                // 🧾 Danh sách đơn hàng (CÓ PHÂN TRANG)
                case "list" -> {
                    String pageParam = request.getParameter("page");
                    int page = (pageParam != null) ? Integer.parseInt(pageParam) : 1;
                    int pageSize = 10;
                    int totalOrders = odao.countAllOrders();
                    int totalPages = (int) Math.ceil((double) totalOrders / pageSize);
                    List<Orders> orderList = odao.getAllOrdersPaging(page, pageSize);

                    request.setAttribute("orderList", orderList);
                    request.setAttribute("currentPage", page);
                    request.setAttribute("totalPages", totalPages);

                    request.getRequestDispatcher("Orders.jsp").forward(request, response);
                }

                // ✏️ Chỉnh sửa đơn hàng
                case "edit" -> {
                    int orderId = Integer.parseInt(request.getParameter("order_id"));
                    Orders order = odao.getOrdersById(orderId);
                    List<Map<String, Object>> detailsList = oddao.getDetailsByOrderId(orderId);

                    List<Products> availableProducts = new ArrayList<>();
                    String sql = """
                        SELECT * FROM Products 
                        WHERE product_id NOT IN (
                            SELECT product_id FROM Orderdetails WHERE order_id = ?
                        )
                    """;
                    try (PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setInt(1, orderId);
                        ResultSet rs = ps.executeQuery();
                        while (rs.next()) {
                            Products p = new Products();
                            p.setId(rs.getInt("product_id"));
                            p.setName(rs.getString("product_name"));
                            availableProducts.add(p);
                        }
                    }

                    if (order != null) {
                        request.setAttribute("order", order);
                        request.setAttribute("detailsList", detailsList);
                        request.setAttribute("availableProducts", availableProducts);
                        request.getRequestDispatcher("Ordersedit.jsp").forward(request, response);
                    } else {
                        response.getWriter().println("<h3 style='color:red;text-align:center;'>⚠️ Không tìm thấy đơn hàng!</h3>");
                    }
                }

                // ❌ Xoá 1 sản phẩm khỏi đơn hàng
                case "deleteDetail" -> {
                    int orderId = Integer.parseInt(request.getParameter("order_id"));
                    int productId = Integer.parseInt(request.getParameter("product_id"));
                    oddao.deleteDetail(orderId, productId);
                    response.sendRedirect("Ordersservlet?action=edit&order_id=" + orderId);
                }

                default -> {
                    response.sendRedirect("Ordersservlet?action=list");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;text-align:center;'>⚠️ Lỗi xử lý dữ liệu: " + e.getMessage() + "</h3>");
        }
    }

    // 🟢 POST: Xử lý cập nhật và hoàn trả kho
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        if (action == null) {
            action = "";
        }

        try (Connection conn = ConnectionDB.getConnection()) {
            conn.setAutoCommit(false); // Bắt đầu Transaction
            
            OrdersDAO odao = new OrdersDAO(conn);
            OrderdetailsDAO oddao = new OrderdetailsDAO(conn);
            ProductsDAO pdao = new ProductsDAO(conn); // ✅ Khởi tạo ProductsDAO

            if (action.equals("update")) {
                int orderId = Integer.parseInt(request.getParameter("order_id"));
                String name = request.getParameter("name");
                String tel = request.getParameter("tel");
                String address = request.getParameter("address");
                String dateStr = request.getParameter("date");
                String newStatus = request.getParameter("status"); // Trạng thái mới từ form

                // 🔥 LOGIC HOÀN KHO KHI HUỶ ĐƠN 🔥
                // 1. Lấy trạng thái cũ trong DB
                Orders currentOrder = odao.getOrdersById(orderId);
                String oldStatus = (currentOrder != null) ? currentOrder.getStatus() : "";

                // 2. Kiểm tra điều kiện:
                // - Trạng thái mới là "cancelled"
                // - Trạng thái cũ KHÔNG phải là "cancelled" (để tránh cộng dồn nếu bấm update nhiều lần)
                if ("cancelled".equalsIgnoreCase(newStatus) && !"cancelled".equalsIgnoreCase(oldStatus)) {
                    
                    // Lấy danh sách sản phẩm trong đơn hàng
                    List<Map<String, Object>> details = oddao.getDetailsByOrderId(orderId);
                    
                    for (Map<String, Object> item : details) {
                        int pId = (int) item.get("product_id");
                        int qty = (int) item.get("quantity");
                        
                        // Gọi hàm cộng lại số lượng vào kho
                        pdao.updateStockAfterCancel(pId, qty);
                    }
                }
                // 🔥 KẾT THÚC LOGIC HOÀN KHO 🔥

                // 3. Cập nhật thông tin đơn hàng
                boolean updatedOrder = odao.updateOrder(orderId, name, tel, address, dateStr, newStatus);
                if (!updatedOrder) {
                    throw new SQLException("Không thể cập nhật thông tin đơn hàng!");
                }

                // 4. Cập nhật số lượng sản phẩm (nếu có thay đổi trong ô input)
                List<Map<String, Object>> details = oddao.getDetailsByOrderId(orderId);
                for (Map<String, Object> d : details) {
                    int productId = (int) d.get("product_id");
                    String qtyParam = "quantity_" + productId;
                    String qtyValue = request.getParameter(qtyParam);
                    if (qtyValue != null && !qtyValue.isEmpty()) {
                        int newQty = Integer.parseInt(qtyValue);
                        boolean ok = oddao.updateQuantity(orderId, productId, newQty);
                        if (!ok) {
                            throw new SQLException("Không thể cập nhật số lượng sản phẩm " + productId);
                        }
                    }
                }
                
                // Cập nhật lại tổng tiền
                oddao.updateOrderTotal(orderId);
                
                conn.commit(); // ✅ Xác nhận Transaction thành công
                response.sendRedirect("Ordersservlet?action=edit&order_id=" + orderId);
            } 
            else if (action.equals("addProduct")) {
                int orderId = Integer.parseInt(request.getParameter("order_id"));
                int productId = Integer.parseInt(request.getParameter("product_id"));
                boolean added = oddao.addProductToOrder(orderId, productId, 1);
                if (!added) {
                    throw new SQLException("Không thể thêm sản phẩm vào đơn hàng!");
                }
                conn.commit();
                response.sendRedirect("Ordersservlet?action=edit&order_id=" + orderId);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;text-align:center;'>❌ Lỗi khi cập nhật đơn hàng: " + e.getMessage() + "</h3>");
        }
    }

    @Override
    public String getServletInfo() {
        return "Quản lý danh sách, chỉnh sửa và cập nhật đơn hàng";
    }
}