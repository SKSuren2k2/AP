package com.suren.controller;

import com.suren.factory.ServiceFactory;
import com.suren.model.User;
import com.suren.facade.Userfacade;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Collect form data
        User user = new User();
        user.setUsername(request.getParameter("username"));
        user.setPassword(request.getParameter("password"));
        user.setName(request.getParameter("name"));
        user.setEmail(request.getParameter("email"));
        user.setContactNo(request.getParameter("contactNo"));
        user.setAddress(request.getParameter("address"));
        user.setRole("Customer"); // default role

        // Use service
        Userfacade userService = ServiceFactory.getUserService();
        boolean success = userService.registerUser(user);

        if (success) {
            request.setAttribute("message", " Registration successful! <a href='login.jsp'>Login here</a>");
        } else {
            request.setAttribute("message", " Registration failed! Please try again.");
        }

        // Forward back to JSP
        request.getRequestDispatcher("/pages/register.jsp").forward(request, response);
    }
}
