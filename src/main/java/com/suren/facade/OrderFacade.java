package com.suren.facade;

import com.suren.dao.OrderDAO;
import com.suren.factory.OrderFactory;
import com.suren.model.Order;

import java.util.List;

public class OrderFacade {
    private final OrderDAO orderDAO = new OrderDAO();

    public boolean placeOrder(int userId, int bookId, int quantity, double pricePerUnit) {
        Order order = OrderFactory.createOrder(userId, bookId, quantity, pricePerUnit);
        return orderDAO.addOrder(order);
    }

    public List<Order> viewAllOrders() {
        return orderDAO.getAllOrders();
    }

    public boolean cancelOrder(int orderId) {
        return orderDAO.deleteOrder(orderId);
    }
}
