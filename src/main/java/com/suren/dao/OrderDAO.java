package com.suren.dao;

import com.suren.model.Order;
import com.suren.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    // Insert new order
    public boolean addOrder(Order order) {
        String sql = "INSERT INTO Orders (userId, bookId, quantity, totalPrice) VALUES (?, ?, ?, ?)";
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getBookId());
            ps.setInt(3, order.getQuantity());
            ps.setDouble(4, order.getTotalPrice());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error adding order: " + e.getMessage());
            return false;
        }
    }

    // Retrieve all orders
    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM Orders ORDER BY orderDate DESC";

        try (Connection con = DBConnection.getInstance().getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                orders.add(new Order.OrderBuilder()
                        .orderId(rs.getInt("orderId"))
                        .userId(rs.getInt("userId"))
                        .bookId(rs.getInt("bookId"))
                        .quantity(rs.getInt("quantity"))
                        .totalPrice(rs.getDouble("totalPrice"))
                        .orderDate(rs.getTimestamp("orderDate"))
                        .build());
            }
        } catch (SQLException e) {
            System.out.println("Error fetching orders: " + e.getMessage());
        }
        return orders;
    }

    // Delete order
    public boolean deleteOrder(int orderId) {
        String sql = "DELETE FROM Orders WHERE orderId=?";
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, orderId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error deleting order: " + e.getMessage());
            return false;
        }
    }
}
