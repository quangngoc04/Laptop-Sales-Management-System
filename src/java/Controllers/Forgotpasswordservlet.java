package Controllers;

import Entities.Users;
import Models.UsersDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "Forgotpasswordservlet", urlPatterns = {"/Forgotpasswordservlet"})
public class Forgotpasswordservlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String fullname = request.getParameter("fullname");

        if (email == null || fullname == null || email.isEmpty() || fullname.isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin!");
            request.getRequestDispatcher("Forgotpassword.jsp").forward(request, response);
            return;
        }

        try {
            UsersDAO dao = new UsersDAO();
            Users user = dao.getUserByEmailAndFullname(email, fullname);

            if (user != null) {
                // ✅ Nếu tìm thấy user, chuyển sang trang đặt lại mật khẩu
                response.sendRedirect("Resetpassword.jsp?userId=" + user.getId());
            } else {
                // ❌ Không tìm thấy người dùng
                request.setAttribute("error", "Email hoặc họ tên không chính xác!");
                request.getRequestDispatcher("Forgotpassword.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("Forgotpassword.jsp").forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Xử lý quên mật khẩu bằng email + họ tên";
    }
}
