package Controllers;

import Models.ConnectionDB;
import Models.OrdersDAO;
import Models.OrderdetailsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet(name = "Orderdeleteservlet", urlPatterns = {"/Orderdeleteservlet"})
public class Orderdeleteservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        int orderId = Integer.parseInt(request.getParameter("id"));

        try (Connection conn = ConnectionDB.getConnection()) {
            // tắt auto-commit để thực hiện transaction an toàn
            conn.setAutoCommit(false);

            OrdersDAO odao = new OrdersDAO(conn);
            OrderdetailsDAO oddao = new OrderdetailsDAO(conn);

            // Xoá chi tiết đơn hàng trước (do có ràng buộc khoá ngoại)
            oddao.deleteAllByOrderId(orderId);

            // Sau đó xoá đơn hàng chính
            boolean success = odao.deleteOrder(orderId);

            if (success) {
                conn.commit();
                response.sendRedirect("Ordersservlet?action=list");
            } else {
                conn.rollback();
                response.getWriter().println("<h3 style='color:red;text-align:center;'>⚠️ Không thể xóa đơn hàng #" + orderId + "!</h3>");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;text-align:center;'>❌ Lỗi khi xóa đơn hàng: " + e.getMessage() + "</h3>");
        }
    }

    @Override
    public String getServletInfo() {
        return "Xóa đơn hàng và toàn bộ chi tiết của nó";
    }
}
