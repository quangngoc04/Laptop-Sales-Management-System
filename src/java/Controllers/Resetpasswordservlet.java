package Controllers;

import Models.UsersDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "Resetpasswordservlet", urlPatterns = {"/Resetpasswordservlet"})
public class Resetpasswordservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Khi truy cập link trực tiếp (ví dụ: Resetpasswordservlet?id=5)
        String idStr = request.getParameter("id");

        if (idStr == null) {
            response.sendRedirect("Forgotpassword.jsp");
            return;
        }

        // Hiển thị form đổi mật khẩu, truyền id sang JSP
        request.setAttribute("userId", idStr);
        request.getRequestDispatcher("Resetpassword.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String password = request.getParameter("password");
        String confirm = request.getParameter("confirm_password");
        String userIdStr = request.getParameter("userId");

        if (password == null || confirm == null || !password.equals(confirm)) {
            request.setAttribute("error", "Mật khẩu nhập lại không khớp!");
            request.getRequestDispatcher("Resetpassword.jsp").forward(request, response);
            return;
        }

        if (userIdStr == null || userIdStr.isEmpty()) {
            request.setAttribute("error", "Thiếu thông tin người dùng. Vui lòng thử lại!");
            request.getRequestDispatcher("Resetpassword.jsp").forward(request, response);
            return;
        }

        try {
            int userId = Integer.parseInt(userIdStr);
            UsersDAO dao = new UsersDAO();
            boolean updated = dao.updatePasswordById(userId, password);

            if (updated) {
                request.setAttribute("success", "Cập nhật mật khẩu thành công!");
            } else {
                request.setAttribute("error", "Không thể cập nhật mật khẩu. Vui lòng thử lại.");
            }

            request.getRequestDispatcher("Resetpassword.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("Resetpassword.jsp").forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet xử lý đặt lại mật khẩu (quên mật khẩu)";
    }
}
