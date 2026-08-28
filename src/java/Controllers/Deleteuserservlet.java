package Controllers;

import Models.ConnectionDB;
import Models.UsersDAO;
import java.io.IOException;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "Deleteuserservlet", urlPatterns = {"/Deleteuserservlet"})
public class Deleteuserservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String idParam = request.getParameter("id"); // ✅ đổi user_id → id

        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect("Usersservlet?msg=invalidid");
            return;
        }

        try {
            int user_id = Integer.parseInt(idParam);
            UsersDAO dao = new UsersDAO();
            boolean deleted = dao.deleteUserById(user_id);

            if (deleted) {
                response.sendRedirect("Usersservlet?msg=deleted");
            } else {
                response.sendRedirect("Usersservlet?msg=deletefail");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("Usersservlet?msg=invalidid");
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet xóa người dùng";
    }
}
