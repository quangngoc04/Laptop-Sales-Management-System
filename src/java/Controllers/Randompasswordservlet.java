package Controllers;

import Models.ConnectionDB;
import Models.UsersDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.security.SecureRandom;
import java.sql.Connection;

@WebServlet(name = "Randompasswordservlet", urlPatterns = {"/Randompasswordservlet"})
public class Randompasswordservlet extends HttpServlet {

    // Hàm sinh mật khẩu ngẫu nhiên
    private String generateRandomPassword(int length) {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*";
        SecureRandom random = new SecureRandom();
        StringBuilder sb = new StringBuilder(length);
        for (int i = 0; i < length; i++) {
            sb.append(chars.charAt(random.nextInt(chars.length())));
        }
        return sb.toString();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        int userId = Integer.parseInt(request.getParameter("id"));
        String newPassword = generateRandomPassword(10); // 🔐 Mật khẩu 10 ký tự

        try (Connection conn = ConnectionDB.getConnection()) {
            UsersDAO udao = new UsersDAO();
            boolean updated = udao.updatePassword(userId, newPassword);

            if (updated) {
                response.getWriter().println(
                    "<h3 style='color:green;text-align:center;'>✅ Đã đổi mật khẩu thành công cho user #" + userId + "</h3>" +
                    "<h4 style='text-align:center;'>🔐 Mật khẩu mới là: <b>" + newPassword + "</b></h4>" +
                    "<div style='text-align:center;margin-top:20px;'>" +
                    "<a href='Usersservlet' style='text-decoration:none;color:white;background:#007bff;padding:8px 16px;border-radius:6px;'>⬅️ Quay lại danh sách người dùng</a>" +
                    "</div>"
                );
            } else {
                response.getWriter().println("<h3 style='color:red;text-align:center;'>❌ Không thể đổi mật khẩu cho user #" + userId + "</h3>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;text-align:center;'>Lỗi khi tạo mật khẩu ngẫu nhiên: " + e.getMessage() + "</h3>");
        }
    }

    @Override
    public String getServletInfo() {
        return "Sinh mật khẩu ngẫu nhiên và cập nhật cho user";
    }
}
