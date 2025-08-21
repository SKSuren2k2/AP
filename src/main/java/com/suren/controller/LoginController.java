package com.suren.controller;

import com.suren.facade.Userfacade;
import com.suren.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginController extends HttpServlet {

    private Userfacade userService;

    @Override
    public void init() {
        userService = new Userfacade();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = null;

        // Default admin login
        if ("admin".equals(username) && "Admin@".equals(password)) {
            user = new User();
            user.setUsername("admin");
            user.setName("Administrator");
            user.setRole("Admin"); // Role set as Admin
        } else {
            // Normal user login via database
            user = userService.loginUser(username, password);
        }

        if (user != null) {
            // Login successful, create session
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            // Redirect based on role
            //User role in this system (Adn]min, user)
            if ("Admin".equals(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/pages/admin.jsp");
            } else {
                response.sendRedirect(request.getContextPath() + "/pages/customerDashboard.jsp");
            }
        } else {
            // Login failed
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp?error=true");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
    }
}
