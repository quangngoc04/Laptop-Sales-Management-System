package Controllers;

import Entities.Users;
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

@WebServlet(name = "Updateuserservlet", urlPatterns = {"/Updateuserservlet"})
public class Updateuserservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        UsersDAO dao = new UsersDAO();
        Users u = dao.getUserById(id);
        request.setAttribute("user", u);
        request.getRequestDispatcher("Updateuser.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        try {
            
            int user_id = Integer.parseInt(request.getParameter("user_id"));
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String full_name = request.getParameter("full_name");
            String roleParam = request.getParameter("role");
            int role = 0; 

            if (roleParam != null && !roleParam.trim().isEmpty()) {
                role = Integer.parseInt(roleParam);
            }
           
            UsersDAO dao = new UsersDAO();
            Users oldUser = dao.getUserById(user_id);

            Users u = new Users();
            u.setId(user_id);
            u.setUsername(username);
            u.setPassword(oldUser.getPassword()); 
            u.setEmail(email);
            u.setFullname(full_name);
            u.setRole(role);

            dao.updateUserInfo(u);
            
            response.sendRedirect("Usersservlet");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Lỗi khi cập nhật user: " + e.getMessage() + "</h3>");
        }
    }

    @Override
    public String getServletInfo() {
        return "Cập nhật thông tin user (không đổi mật khẩu)";
    }
}
