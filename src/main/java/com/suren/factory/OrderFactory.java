package com.suren.factory;

import com.suren.model.Order;
import java.sql.Timestamp;

public class OrderFactory {
    public static Order createOrder(int userId, int bookId, int quantity, double pricePerUnit) {
        double total = pricePerUnit * quantity;
        return new Order.OrderBuilder()
                .userId(userId)
                .bookId(bookId)
                .quantity(quantity)
                .totalPrice(total)
                .orderDate(new Timestamp(System.currentTimeMillis()))
                .build();
    }
}
