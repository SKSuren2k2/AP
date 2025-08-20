package com.suren.controller;

import com.suren.facade.ContactMessageFacade;
import com.suren.factory.ContactMessageFactory;
import com.suren.model.ContactMessage;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/sendContact")
public class ContactController extends HttpServlet {

    private ContactMessageFacade facade;

    @Override
    public void init() {
        facade = new ContactMessageFacade();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set response content type
        response.setContentType("text/html;charset=UTF-8");

        try {
            // Get session to check if user is logged in
            HttpSession session = request.getSession(false);
            Integer userId = null;

            // Check if user is logged in
            if (session != null && session.getAttribute("userId") != null) {
                userId = (Integer) session.getAttribute("userId");
                System.out.println("📝 Message from logged-in user ID: " + userId);
            } else {
                System.out.println("📝 Message from guest user");
            }

            // Get form parameters
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String subject = request.getParameter("subject");
            String messageText = request.getParameter("message");

            // Validate input
            if (name == null || name.trim().isEmpty() ||
                    email == null || email.trim().isEmpty() ||
                    subject == null || subject.trim().isEmpty() ||
                    messageText == null || messageText.trim().isEmpty()) {

                request.setAttribute("msgError", "All fields are required!");
                request.getRequestDispatcher("/pages/contact.jsp").forward(request, response);
                return;
            }

            // Validate email format
            if (!isValidEmail(email)) {
                request.setAttribute("msgError", "Please enter a valid email address!");
                request.getRequestDispatcher("/pages/contact.jsp").forward(request, response);
                return;
            }

            // Create ContactMessage using factory
            ContactMessage message = ContactMessageFactory.create(
                    userId,
                    name.trim(),
                    email.trim(),
                    subject.trim(),
                    messageText.trim()
            );

            // Save message using facade
            boolean success = facade.sendMessage(message);

            if (success) {
                System.out.println("✅ Contact message saved successfully!");
                request.setAttribute("msgSuccess", "Your message has been sent successfully! We'll get back to you soon.");
            } else {
                System.err.println("❌ Failed to save contact message");
                request.setAttribute("msgError", "Failed to send your message. Please try again.");
            }

        } catch (Exception e) {
            System.err.println("❌ Error processing contact form: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("msgError", "An error occurred while processing your message. Please try again.");
        }

        // Forward back to contact page
        request.getRequestDispatcher("/pages/contact.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect GET requests to contact page
        response.sendRedirect(request.getContextPath() + "/pages/contact.jsp");
    }

    // Helper method to validate email
    private boolean isValidEmail(String email) {
        if (email == null || email.trim().isEmpty()) {
            return false;
        }

        // Basic email validation regex
        String emailPattern = "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$";
        return email.matches(emailPattern);
    }
}