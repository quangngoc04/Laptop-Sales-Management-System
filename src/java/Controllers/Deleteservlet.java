package Controllers;

import Entities.Products;
import Models.ConnectionDB;
import Models.ProductsDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.Statement;

@WebServlet(name = "Deleteservlet", urlPatterns = {"/Deleteservlet"})
public class Deleteservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("product_id");
        if (idStr == null) {
            response.sendRedirect("Adminservlet");
            return;
        }

        try {
            int id = Integer.parseInt(idStr);
            ProductsDAO dao = new ProductsDAO(ConnectionDB.getConnection());
            Products product = dao.getProductById(id);

            if (product == null) {
                response.sendRedirect("Adminservlet?msg=notfound");
                return;
            }

            request.setAttribute("product", product);
            request.getRequestDispatcher("Delete.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Adminservlet?msg=error");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("product_id");
        if (idStr == null) {
            response.sendRedirect("Adminservlet");
            return;
        }

        try {
            int id = Integer.parseInt(idStr);
            ProductsDAO dao = new ProductsDAO(ConnectionDB.getConnection());

            // 1️⃣ Xóa sản phẩm
            dao.deleteProduct(id);
            System.out.println("🟢 Xóa product_id = " + request.getParameter("product_id"));

            // 2️⃣ Reset lại AUTO_INCREMENT (nhẹ hơn và an toàn)
            try (Connection conn = ConnectionDB.getConnection();
                 Statement st = conn.createStatement()) {
                st.execute("ALTER TABLE Products AUTO_INCREMENT = 1");
            }

            // 3️⃣ Quay về admin
            response.sendRedirect("Adminservlet?msg=deleted");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Adminservlet?msg=error");
        }
    }

    @Override
    public String getServletInfo() {
        return "Delete product and reset product IDs automatically";
    }
}
