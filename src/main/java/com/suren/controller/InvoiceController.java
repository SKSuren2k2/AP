package com.suren.controller;

import com.suren.dao.BookDAO;
import com.suren.dao.InvoiceDAO;
import com.suren.model.Book;
import com.suren.model.Invoice;
import com.suren.model.InvoiceDetail;
import com.suren.util.DBConnection; // You should have a DB connection utility

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;

@WebServlet("/invoice")
public class InvoiceController extends HttpServlet {

    private BookDAO bookDAO;
    private InvoiceDAO invoiceDAO;

    @Override
    public void init() throws ServletException {
        try {
            Connection conn = DBConnection.getConnection(); // get a DB connection
            this.bookDAO = new BookDAO();
            this.invoiceDAO = new InvoiceDAO(conn);
        } catch (Exception e) {
            throw new ServletException("Cannot initialize DAOs", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if ("create".equals(action)) {
            createInvoice(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    private void createInvoice(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            response.sendRedirect("/pages/invoice.jsp");
            return;
        }

        String bookIdParam = request.getParameter("bookId");
        if (bookIdParam == null) {
            request.setAttribute("error", "Book ID missing!");
            request.getRequestDispatcher("/pages/error.jsp").forward(request, response);
            return;
        }

        int bookId = Integer.parseInt(bookIdParam);
        Book book = bookDAO.getBookById(bookId);

        if (book == null || book.getStock() <= 0) {
            request.setAttribute("error", "Book not available or out of stock");
            request.getRequestDispatcher("/pages/error.jsp").forward(request, response);
            return;
        }

        // Wrap double price to BigDecimal
        BigDecimal price = BigDecimal.valueOf(book.getPrice());

        // Create invoice
        Invoice invoice = new Invoice();
        invoice.setUserId(userId);
        invoice.setTotal(price);
        invoice.setDiscount(BigDecimal.ZERO);
        invoice.setFinalAmount(price);

        int invoiceId = invoiceDAO.createInvoice(invoice);

        if (invoiceId > 0) {
            invoice.setInvoiceId(invoiceId);

            // Add invoice detail
            InvoiceDetail detail = new InvoiceDetail();
            detail.setInvoiceId(invoiceId);
            detail.setBookId(bookId);
            detail.setQuantity(1);
            detail.setPrice(price);
            detail.setTotal(price);
            invoiceDAO.addInvoiceDetail(detail);

            // Update book stock
            bookDAO.updateStock(bookId, book.getStock() - 1);

            // Forward to invoice.jsp
            request.setAttribute("invoice", invoice);
            request.getRequestDispatcher("/pages/invoice.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Failed to create invoice");
            request.getRequestDispatcher("/pages/error.jsp").forward(request, response);
        }
    }
}
