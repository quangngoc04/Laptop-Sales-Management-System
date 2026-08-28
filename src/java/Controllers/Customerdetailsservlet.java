package Controllers;

import Entities.Users;
import Models.UsersDAO;
import Models.ConnectionDB;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "Customerdetailsservlet", urlPatterns = {"/Customerdetailsservlet"})
public class Customerdetailsservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("Loginservlet");
            return;
        }

        try {
            String username = (String) session.getAttribute("username");
            UsersDAO dao = new UsersDAO();
            Users user = dao.getUserByUsername(username);

            request.setAttribute("user", user);
            request.getRequestDispatcher("Customerdetails.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("username") == null) {
                response.sendRedirect("Loginservlet");
                return;
            }

            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String email = request.getParameter("email");
            String full_name = request.getParameter("full_name");

            UsersDAO dao = new UsersDAO();
            dao.updateUser(username, password, email, full_name);

            session.setAttribute("username", username); // cập nhật lại session
            response.sendRedirect("Trangchuservlet");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
