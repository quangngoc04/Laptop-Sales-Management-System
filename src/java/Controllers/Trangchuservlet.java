package Controllers;

import Entities.Products;
import Models.ConnectionDB;
import Models.ProductsDAO;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "Trangchuservlet", urlPatterns = {"/Trangchuservlet"})
public class Trangchuservlet extends HttpServlet {

   @Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    try {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        ProductsDAO dao = new ProductsDAO(ConnectionDB.getConnection());

        String tensp = request.getParameter("tensp");
        String pageStr = request.getParameter("page");

        int page = (pageStr == null) ? 1 : Integer.parseInt(pageStr);
        int limit = 8; // 8 SP / trang
        int offset = (page - 1) * limit;

        List<Products> list;
        int totalProducts;
if (tensp != null && !tensp.trim().isEmpty()) {
    totalProducts = dao.searchByName(tensp).size(); 
    list = dao.searchByNamePaging(tensp, offset, limit);
    request.setAttribute("searchKeyword", tensp);
} else {
    list = dao.getProductsByPage(offset, limit);
    totalProducts = dao.getTotalProducts();
}

        int totalPages = (int) Math.ceil((double) totalProducts / limit);

        request.setAttribute("listProducts", list);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);

        request.getRequestDispatcher("index.jsp").forward(request, response);

    } catch (Exception e) {
        e.printStackTrace();
        throw new ServletException("Lỗi phân trang: " + e.getMessage());
    }
}
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Trang chủ hiển thị danh sách sản phẩm và tìm kiếm theo tên";
    }
}
