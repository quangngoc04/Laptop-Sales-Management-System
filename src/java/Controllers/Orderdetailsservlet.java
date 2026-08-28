package Controllers;

import Entities.Orders;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.util.List;
import java.util.Map;
import Models.ConnectionDB;
import Models.OrdersDAO;
import Models.OrderdetailsDAO;

@WebServlet(name = "Orderdetailsservlet", urlPatterns = {"/Orderdetailsservlet"})
public class Orderdetailsservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String idParam = request.getParameter("id");

        if (idParam == null || idParam.isEmpty()) {
            response.getWriter().println("<h3 style='color:red;text-align:center;'>❌ Không có mã đơn hàng!</h3>");
            return;
        }

        try (Connection conn = ConnectionDB.getConnection()) {
            int orderId = Integer.parseInt(idParam);

            // 🔹 Lấy thông tin đơn hàng
            OrdersDAO ordersDAO = new OrdersDAO(conn);
            Orders order = ordersDAO.getOrdersById(orderId);

            // 🔹 Lấy danh sách chi tiết (join với products)
            OrderdetailsDAO detailsDAO = new OrderdetailsDAO(conn);
            List<Map<String, Object>> orderDetails = detailsDAO.getDetailsByOrderId(orderId);

            if (order != null) {
                request.setAttribute("order", order);
                request.setAttribute("orderDetails", orderDetails);
                request.getRequestDispatcher("Orderdetails.jsp").forward(request, response);
            } else {
                response.getWriter().println("<h3 style='color:red;text-align:center;'>⚠️ Không tìm thấy đơn hàng!</h3>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;text-align:center;'>Lỗi: " + e.getMessage() + "</h3>");
        }
    }

    @Override
    public String getServletInfo() {
        return "Hiển thị chi tiết đơn hàng (có join với Products)";
    }
}
