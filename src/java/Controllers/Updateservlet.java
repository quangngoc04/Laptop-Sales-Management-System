/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controllers;

import Entities.Products;
import Models.ConnectionDB;
import Models.ProductsDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.InputStream;
import java.nio.file.Files;

/**
 *
 * @author Admin
 */
@WebServlet(name = "Updateservlet", urlPatterns = {"/Updateservlet"})
@MultipartConfig
public class Updateservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            ProductsDAO dao = new ProductsDAO(ConnectionDB.getConnection());
            Products p = dao.getProductById(id);

            request.setAttribute("product", p);
            request.getRequestDispatcher("Update.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Lỗi khi tải thông tin sản phẩm!");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

       
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    try {
        int id = Integer.parseInt(request.getParameter("product_id"));
        String product_name = request.getParameter("product_name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        int stock_quantity = Integer.parseInt(request.getParameter("stock_quantity"));
        String category = request.getParameter("category");
        String brand = request.getParameter("brand");
        String manufacturer = request.getParameter("manufacturer");
        String oldImage = request.getParameter("oldImage");

        Part filePart = request.getPart("image");
        String fileName = oldImage; // mặc định giữ nguyên ảnh cũ

       
        String uploadPath = "D:\\NetBeansProjects\\Luyentap\\QLBanHangMayTinh\\web\\images";
        if (filePart != null && filePart.getSize() > 0) {
        
            File oldFile = new File(uploadPath, oldImage);
            if (oldFile.exists()) {
                oldFile.delete();
            }

            // Lưu ảnh mới
            fileName = filePart.getSubmittedFileName();
            File newFile = new File(uploadPath, fileName);

            try (InputStream fileContent = filePart.getInputStream()) {
                Files.copy(fileContent, newFile.toPath());
            }
        }

        Products p = new Products();
        p.setId(id);
        p.setName(product_name);
        p.setDescription(description);
        p.setPrice(price);
        p.setQuantity(stock_quantity);
        p.setCategory(category);
        p.setBrand(brand);
        p.setManufacturer(manufacturer);
        p.setImage(fileName);

        ProductsDAO dao = new ProductsDAO(ConnectionDB.getConnection());
        dao.updateProduct(p);

        response.sendRedirect("Adminservlet");

    } catch (Exception e) {
        e.printStackTrace();
        response.getWriter().println("<h3 style='color:red;'>Lỗi khi cập nhật sản phẩm: " + e.getMessage() + "</h3>");
    }
    }
}