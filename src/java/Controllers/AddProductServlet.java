package Controllers;

import Entities.Products;
import Models.ConnectionDB;
import Models.ProductsDAO;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@MultipartConfig(
        fileSizeThreshold = 1024*1024,
        maxFileSize = 10*1024*1024,
        maxRequestSize = 50*1024*1024
)
@WebServlet(name = "AddProductServlet", urlPatterns = {"/Addproductservlet"})

public class AddProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private ProductsDAO productDAO;

    @Override
    public void init() throws ServletException {
        try {
            productDAO = new ProductsDAO(ConnectionDB.getConnection());
        } catch (SQLException ex) {
            Logger.getLogger(AddProductServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        try {
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock_quantity = Integer.parseInt(request.getParameter("stock_quantity"));
            String category = request.getParameter("category");
            String brand = request.getParameter("brand");
            String manufacturer = request.getParameter("manufacturer");

            // Xử lý upload ảnh
            Part filePart = request.getPart("image");
            String fileName = null;

            if (filePart != null && filePart.getSize() > 0) {
                fileName = filePart.getSubmittedFileName();
                String uploadPath = "D:\\NetBeansProjects\\Luyentap\\QLBanHangMayTinh\\web\\images";

                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                File file = new File(uploadDir, fileName);
                int count = 1;
                String baseName = fileName.contains(".")
                        ? fileName.substring(0, fileName.lastIndexOf("."))
                        : fileName;
                String extension = fileName.contains(".")
                        ? fileName.substring(fileName.lastIndexOf("."))
                        : "";

                while (file.exists()) {
                    fileName = baseName + "_" + count + extension;
                    file = new File(uploadDir, fileName);
                    count++;
                }

                try (InputStream fileContent = filePart.getInputStream()) {
                    Files.copy(fileContent, file.toPath());
                }
            }

            // Tạo đối tượng sản phẩm
            Products p = new Products();
            p.setName(name);
            p.setDescription(description);
            p.setPrice(price);
            p.setQuantity(stock_quantity);
            p.setCategory(category);
            p.setBrand(brand);
            p.setManufacturer(manufacturer);
            p.setImage(fileName);

            // Lưu vào DB
            productDAO.insertProduct(p);

            // Quay lại trang admin
            response.sendRedirect("Adminservlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>❌ Lỗi khi thêm sản phẩm: " + e.getMessage() + "</h3>");
        }
    }
}

