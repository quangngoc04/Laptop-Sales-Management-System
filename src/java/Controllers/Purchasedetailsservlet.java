package Controllers;

import Entities.Orderdetails;
import Entities.Orders;
import Entities.Products;
import Models.ConnectionDB;
import Models.OrderdetailsDAO;
import Models.OrdersDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet(name = "Purchasedetailsservlet", urlPatterns = {"/Purchasedetailsservlet"})
public class Purchasedetailsservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int orderId = Integer.parseInt(request.getParameter("order_id"));
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        try {
            OrderdetailsDAO dao = new OrderdetailsDAO(ConnectionDB.getConnection());
            OrdersDAO ordersDAO = new OrdersDAO(ConnectionDB.getConnection());
            Orders order = ordersDAO.getOrdersById(orderId);
            List<Map<String, Object>> list = dao.getDetailsByOrderId(orderId);
            if (order != null) {
                request.setAttribute("order", order);
                request.setAttribute("productList", list);
                request.getRequestDispatcher("Purchasedetails.jsp").forward(request, response);
            } else {
                response.getWriter().println("<h3 style='color:red;text-align:center;'>⚠️ Không tìm thấy đơn hàng!</h3>");
            }
           

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
