package com.suren.controller;

import com.suren.facade.OrderFacade;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class OrderController extends HttpServlet {
    private final OrderFacade orderFacade = new OrderFacade();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("placeOrder".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("userId"));
            int bookId = Integer.parseInt(request.getParameter("bookId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            double price = Double.parseDouble(request.getParameter("price"));

            boolean success = orderFacade.placeOrder(userId, bookId, quantity, price);

            request.setAttribute("message", success ? "Order placed successfully!" : "Failed to place order.");
            request.getRequestDispatcher("/pages/order.jsp").forward(request, response);
        }
    }
}
