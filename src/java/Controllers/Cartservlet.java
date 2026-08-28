package Controllers;

import Entities.Products;
import Models.ConnectionDB;
import Models.ProductsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet(name = "Cartservlet", urlPatterns = {"/Cartservlet"})
public class Cartservlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        String action = request.getParameter("action");
        if (action == null) action = "";

        try {
            ProductsDAO pdao = new ProductsDAO(ConnectionDB.getConnection());
            Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
            if (cart == null) cart = new HashMap<>();

            switch (action) {

                // ===========================
                // 1) THÊM SẢN PHẨM VÀO GIỎ
                // ===========================
                case "add" -> {
                    int productId = Integer.parseInt(request.getParameter("product_id"));
                    int quantity = Integer.parseInt(request.getParameter("quantity"));

                    Products p = pdao.getProductById(productId);
                    if (p == null) {
                        response.sendRedirect("Cartservlet?action=view");
                        return;
                    }

                    int stock = p.getQuantity();
                    int currentInCart = cart.getOrDefault(productId, 0);

                    if (currentInCart + quantity > stock) {
                        request.setAttribute("error", 
                            "Sản phẩm \"" + p.getName() + 
                            "\" chỉ còn " + stock + " hàng. Xin chọn lại.");
                        request.getRequestDispatcher("Cartservlet?action=view")
                               .forward(request, response);
                        return;
                    }

                    cart.put(productId, currentInCart + quantity);
                    session.setAttribute("cart", cart);
                    response.sendRedirect("Cartservlet?action=view");
                }

                // ===========================
                // 2) XÓA SẢN PHẨM KHỎI GIỎ
                // ===========================
                case "remove" -> {
                    int productId = Integer.parseInt(request.getParameter("product_id"));
                    cart.remove(productId);
                    session.setAttribute("cart", cart);
                    response.sendRedirect("Cartservlet?action=view");
                }

                // ===========================
                // 3) XÓA TOÀN BỘ GIỎ HÀNG
                // ===========================
                case "clear" -> {
                    session.removeAttribute("cart");
                    response.sendRedirect("Cartservlet?action=view");
                }

                // ===========================
                // 4) HIỂN THỊ GIỎ HÀNG
                // ===========================
                case "view" -> {
                    List<Map<String, Object>> cartList = new ArrayList<>();
                    double total = 0;

                    for (Integer id : cart.keySet()) {
                        Products p = pdao.getProductById(id);
                        if (p != null) {
                            int qty = cart.get(id);

                            // Kiểm tra tồn kho khi load giỏ
                            if (qty > p.getQuantity()) {
                                request.setAttribute("error",
                                    "Sản phẩm \"" + p.getName() + 
                                    "\" chỉ còn " + p.getQuantity() + " hàng. Xin chọn lại.");
                                // Không xóa giỏ – chỉ báo lỗi
                            }

                            double subtotal = p.getPrice() * qty;
                            total += subtotal;

                            Map<String, Object> item = new HashMap<>();
                            item.put("product", p);
                            item.put("quantity", qty);
                            item.put("subtotal", subtotal);
                            cartList.add(item);
                        }
                    }

                    request.setAttribute("cartList", cartList);
                    request.setAttribute("total", total);
                    request.getRequestDispatcher("Cart.jsp").forward(request, response);
                }
                
case "update" -> {
    int productId = Integer.parseInt(request.getParameter("product_id"));
    int newQty = Integer.parseInt(request.getParameter("quantity"));

    Products p = pdao.getProductById(productId);
    if (p == null) {
        response.sendRedirect("Cartservlet?action=view");
        return;
    }

    if (newQty > p.getQuantity()) {
        request.setAttribute("error",
            "Sản phẩm \"" + p.getName() + "\" chỉ còn " + p.getQuantity() + " hàng. Xin chọn lại.");
        
        request.getRequestDispatcher("Cartservlet?action=view")
               .forward(request, response);
        return;
    }

    if (newQty <= 0) cart.remove(productId);
    else cart.put(productId, newQty);

    session.setAttribute("cart", cart);
    response.sendRedirect("Cartservlet?action=view");
}
                default -> response.sendRedirect("Trangchuservlet");
                
            }
            

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;text-align:center;'>❌ Lỗi giỏ hàng: " + e.getMessage() + "</h3>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
