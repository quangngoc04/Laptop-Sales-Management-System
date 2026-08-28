package Controllers;

import Entities.Orderdetails;
import Models.ConnectionDB;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import Models.OrdersDAO;
import Models.ProductsDAO;
import Models.OrderdetailsDAO;
import jakarta.servlet.annotation.WebServlet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(name = "Cancelorderservlet", urlPatterns = {"/Cancelorderservlet"})
public class Cancelorderservlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int order_id = Integer.parseInt(request.getParameter("order_id"));

        // Lấy danh sách sản phẩm trong đơn hàng
        OrderdetailsDAO orderdetailsDAO = null;
        try {
            orderdetailsDAO = new OrderdetailsDAO(ConnectionDB.getConnection());
        } catch (SQLException ex) {
            Logger.getLogger(Cancelorderservlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        ProductsDAO productDAO = null;
        try {
            productDAO = new ProductsDAO(ConnectionDB.getConnection());
        } catch (SQLException ex) {
            Logger.getLogger(Cancelorderservlet.class.getName()).log(Level.SEVERE, null, ex);
        }

        var items = orderdetailsDAO.getItemsByOrderId(order_id);

        // Cộng trả số lượng về stock_quantity
        for (var item : items) {
            productDAO.updateStockAfterCancel(item.getProduct_id(), item.getQuantity());
        }

        // Cập nhật trạng thái đơn hàng
        OrdersDAO ordersDAO = null;
        try {
            ordersDAO = new OrdersDAO(ConnectionDB.getConnection());
        } catch (SQLException ex) {
            Logger.getLogger(Cancelorderservlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        ordersDAO.updateStatus(order_id, "cancelled");

        response.sendRedirect("Historypurchaseservlet");
    }
}