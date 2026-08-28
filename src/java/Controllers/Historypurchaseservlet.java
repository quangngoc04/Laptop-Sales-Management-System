package Controllers;

import Entities.Orders;
import Models.ConnectionDB;
import Models.OrdersDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "Historypurchaseservlet", urlPatterns = {"/Historypurchaseservlet"})
public class Historypurchaseservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("Loginservlet");
            return;
        }

        try {
            OrdersDAO dao = new OrdersDAO(ConnectionDB.getConnection());
            List<Orders> list = dao.getOrdersByUserId(userId);

            request.setAttribute("orders", list);
            request.getRequestDispatcher("Historypurchase.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
