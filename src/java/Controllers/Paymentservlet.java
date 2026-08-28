package Controllers;

import Entities.Products;
import Models.ConnectionDB;
import Models.OrderdetailsDAO;
import Models.OrdersDAO;
import Models.ProductsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet(name = "Paymentservlet", urlPatterns = {"/Paymentservlet"})
public class Paymentservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        List<Map<String, Object>> cartList = new ArrayList<>();
        double total = 0;

        try {
            ProductsDAO dao = new ProductsDAO(ConnectionDB.getConnection());

            if (cart != null) {
                for (Integer id : cart.keySet()) {
                    Products p = dao.getProductById(id);
                    if (p != null) {
                        int qty = cart.get(id);
                        double subtotal = p.getPrice() * qty;
                        total += subtotal;

                        Map<String, Object> item = new HashMap<>();
                        item.put("product", p);
                        item.put("quantity", qty);
                        item.put("subtotal", subtotal);

                        cartList.add(item);
                    }
                }
            }

            request.setAttribute("cartList", cartList);
            request.setAttribute("total", total);
            request.getRequestDispatcher("Payment.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            response.sendRedirect("Loginservlet");
            return;
        }

        String name = request.getParameter("name");
        String tel = request.getParameter("tel");
        String address = request.getParameter("address");

        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.getWriter().println("Giỏ hàng trống!");
            return;
        }

        try {
            OrdersDAO orderDAO = new OrdersDAO(ConnectionDB.getConnection());
            OrderdetailsDAO detailDAO = new OrderdetailsDAO(ConnectionDB.getConnection());
            ProductsDAO productDAO = new ProductsDAO(ConnectionDB.getConnection());

            double total = 0;

            // --- 1. KIỂM TRA TỒN KHO TRƯỚC KHI THANH TOÁN ---
            for (Integer id : cart.keySet()) {
                Products p = productDAO.getProductById(id);
                int qtyInCart = cart.get(id);

                if (p.getQuantity() < qtyInCart) {

                    String message = "Sản phẩm " + p.getName() +
                            " chỉ còn " + p.getQuantity() + " hàng. Xin chọn lại.";

                    request.setAttribute("error", message);
                    request.getRequestDispatcher("Cart.jsp").forward(request, response);
                    return;
                }
            }

            // --- 2. TÍNH TỔNG TIỀN ---
            for (Integer id : cart.keySet()) {
                Products p = productDAO.getProductById(id);
                total += p.getPrice() * cart.get(id);
            }

            // --- 3. TẠO ĐƠN HÀNG ---
            int orderId = orderDAO.insertorder(userId, total, name, tel, address);

            // --- 4. THÊM CHI TIẾT ĐƠN HÀNG + TRỪ TỒN KHO ---
            for (Integer id : cart.keySet()) {
                Products p = productDAO.getProductById(id);
                int qty = cart.get(id);

                detailDAO.addProductToOrder(orderId, id, qty);

                // TRỪ TỒN KHO
                int newStock = p.getQuantity() - qty;
                productDAO.updateStock(id, newStock);
            }

            // --- 5. XÓA GIỎ HÀNG ---
            session.removeAttribute("cart");

            // --- 6. CHUYỂN TỚI LỊCH SỬ ---
            response.sendRedirect("Historypurchaseservlet");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
