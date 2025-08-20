package com.suren.controller;

import com.suren.dao.BookDAO;
import com.suren.model.Book;
import com.suren.util.DBConnection;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Books")
public class BookController extends HttpServlet {

    private BookDAO bookDAO = new BookDAO();

    // Handles GET requests – display books
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        out.println("<!DOCTYPE html>");
        out.println("<html><head><title>Books Dashboard</title></head><body>");
        out.println("<h1>Books Dashboard</h1>");

        try {
            // Test database connection
            boolean connectionTest = DBConnection.testConnection();
            out.println("<p>Database Connection: " + (connectionTest ? "SUCCESS ✅" : "FAILED ❌") + "</p>");

            // Retrieve all books
            List<Book> books = bookDAO.getAllBooks();

            if (books != null && !books.isEmpty()) {
                out.println("<p>Books found: " + books.size() + "</p>");
                out.println("<table border='1' cellpadding='5'>");
                out.println("<tr><th>ID</th><th>Title</th><th>Author</th><th>Price</th><th>Stock</th><th>Category</th><th>Image</th></tr>");

                for (Book book : books) {
                    out.println("<tr>");
                    out.println("<td>" + book.getId() + "</td>");
                    out.println("<td>" + book.getTitle() + "</td>");
                    out.println("<td>" + book.getAuthor() + "</td>");
                    out.println("<td>Rs " + book.getPrice() + "</td>");
                    out.println("<td>" + book.getStock() + "</td>");
                    out.println("<td>" + book.getCategory() + "</td>");
                    out.println("<td>" + book.getImageName() + "</td>");
                    out.println("</tr>");
                }

                out.println("</table>");
            } else {
                out.println("<p>No books found.</p>");
            }

            // Add Book Form
            out.println("<h2>Add New Book</h2>");
            out.println("<form action='Books' method='post'>");
            out.println("Title: <input type='text' name='title' required><br>");
            out.println("Author: <input type='text' name='author'><br>");
            out.println("Category: <input type='text' name='category' required><br>");
            out.println("Price: <input type='number' step='0.01' name='price' required><br>");
            out.println("Stock: <input type='number' name='stock'><br>");
            out.println("Image URL: <input type='text' name='image' required><br>");
            out.println("<button type='submit'>Add Book</button>");
            out.println("</form>");

        } catch (Exception e) {
            out.println("<h2>Error occurred:</h2>");
            out.println("<pre style='color:red;'>");
            e.printStackTrace(out);
            out.println("</pre>");
        }

        out.println("</body></html>");
    }

    // Handles POST requests – add a new book
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        try {
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String category = request.getParameter("category");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock = 0;
            try {
                stock = Integer.parseInt(request.getParameter("stock"));
            } catch (NumberFormatException e) {
                stock = 0; // default if not provided
            }
            String imageName = request.getParameter("image");

            Book book = new Book(0, title, author, category, price, stock, imageName);

            boolean success = bookDAO.addBook(book);

            if (success) {
                response.sendRedirect("Books"); // redirect back to GET to display all books
            } else {
                response.getWriter().println("Failed to add book. Please try again.");
            }

        } catch (Exception e) {
            response.getWriter().println("<h2>Error adding book:</h2>");
            e.printStackTrace(response.getWriter());
        }
    }
}
