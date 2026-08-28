/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controllers;

import Entities.Orders;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import Models.ConnectionDB;
import Models.OrdersDAO;
import java.io.PrintWriter;

/**
 *
 * @author Admin
 */
@WebServlet(name = "Orderssearchservlet", urlPatterns = {"/Orderssearchservlet"})
public class Orderssearchservlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet Orderssearchservlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet Orderssearchservlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String keyword = request.getParameter("keyword");

        // Nếu không nhập gì → quay lại danh sách
        if (keyword == null || keyword.trim().isEmpty()) {
            response.sendRedirect("Ordersservlet");
            return;
        }

        try (Connection conn = ConnectionDB.getConnection()) {
            OrdersDAO dao = new OrdersDAO(conn);
            List<Orders> orderList;

            // Nếu nhập toàn số → tìm theo userId
            if (keyword.matches("\\d+")) {
                int userId = Integer.parseInt(keyword.trim());
                orderList = dao.getOrdersByUserId(userId);
            } else {
                // Ngược lại → tìm theo tên (LIKE)
                orderList = dao.getOrdersByName(keyword.trim());
            }

            // 🧮 Tính tổng đơn và tổng tiền (bỏ qua cancelled)
            int totalOrders = 0;
            double totalAmount = 0;

            for (Orders o : orderList) {
                if (o.getStatus() != null && !"cancelled".equalsIgnoreCase(o.getStatus())) {
                    totalOrders++;
                    if (o.getTotal() != 0)
                        totalAmount = totalAmount+o.getTotal();
                }
            }

            // Trả dữ liệu về JSP
            request.setAttribute("orderList", orderList);
            request.setAttribute("totalOrders", totalOrders);
            request.setAttribute("totalAmount", totalAmount);
            request.setAttribute("searchKeyword", keyword); // 👈 quan trọng

            request.getRequestDispatcher("Orders.jsp").forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;text-align:center;'>⚠️ Lỗi kết nối hoặc truy vấn CSDL!</h3>");
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         doGet(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
