package com.suren.model;

import java.sql.Timestamp;

public class Order {
    private int orderId;
    private int userId;
    private int bookId;
    private int quantity;
    private double totalPrice;
    private Timestamp orderDate;

    // Constructor
    public Order(int orderId, int userId, int bookId, int quantity, double totalPrice, Timestamp orderDate) {
        this.orderId = orderId;
        this.userId = userId;
        this.bookId = bookId;
        this.quantity = quantity;
        this.totalPrice = totalPrice;
        this.orderDate = orderDate;
    }

    // Builder
    public static class OrderBuilder {
        private int orderId;
        private int userId;
        private int bookId;
        private int quantity;
        private double totalPrice;
        private Timestamp orderDate;

        public OrderBuilder orderId(int orderId) { this.orderId = orderId; return this; }
        public OrderBuilder userId(int userId) { this.userId = userId; return this; }
        public OrderBuilder bookId(int bookId) { this.bookId = bookId; return this; }
        public OrderBuilder quantity(int quantity) { this.quantity = quantity; return this; }
        public OrderBuilder totalPrice(double totalPrice) { this.totalPrice = totalPrice; return this; }
        public OrderBuilder orderDate(Timestamp orderDate) { this.orderDate = orderDate; return this; }

        public Order build() { return new Order(orderId, userId, bookId, quantity, totalPrice, orderDate); }
    }

    // Getters
    public int getOrderId() { return orderId; }
    public int getUserId() { return userId; }
    public int getBookId() { return bookId; }
    public int getQuantity() { return quantity; }
    public double getTotalPrice() { return totalPrice; }
    public Timestamp getOrderDate() { return orderDate; }
}
