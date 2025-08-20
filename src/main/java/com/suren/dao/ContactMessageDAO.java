package com.suren.dao;

import com.suren.model.ContactMessage;
import com.suren.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ContactMessageDAO {

    // Save contact message (works for both logged-in users and guests)
    public boolean save(ContactMessage msg) {
        String sql = "INSERT INTO ContactMessages (userId, senderName, senderEmail, subject, message) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            // Set userId (can be null for guest users)
            if (msg.getUserId() != null) {
                stmt.setInt(1, msg.getUserId());
            } else {
                stmt.setNull(1, java.sql.Types.INTEGER);
            }

            stmt.setString(2, msg.getSenderName());
            stmt.setString(3, msg.getSenderEmail());
            stmt.setString(4, msg.getSubject());
            stmt.setString(5, msg.getMessage());

            int rowsAffected = stmt.executeUpdate();

            if (rowsAffected > 0) {
                System.out.println("✅ Contact message saved successfully!");
                System.out.println("From: " + msg.getSenderName() + " (" + msg.getSenderEmail() + ")");
                System.out.println("Subject: " + msg.getSubject());
                return true;
            } else {
                System.err.println("❌ Failed to save contact message - no rows affected");
                return false;
            }

        } catch (SQLException e) {
            System.err.println("❌ Error saving contact message: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Get all contact messages (for admin view)
    public List<ContactMessage> getAllMessages() {
        List<ContactMessage> messages = new ArrayList<>();
        String sql = "SELECT messageId, userId, senderName, senderEmail, subject, message, created_at " +
                "FROM ContactMessages ORDER BY created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                ContactMessage message = new ContactMessage(
                        rs.getInt("messageId"),
                        rs.getObject("userId") != null ? rs.getInt("userId") : null,
                        rs.getString("senderName"),
                        rs.getString("senderEmail"),
                        rs.getString("subject"),
                        rs.getString("message"),
                        rs.getTimestamp("created_at")
                );
                messages.add(message);
            }

        } catch (SQLException e) {
            System.err.println("Error retrieving contact messages: " + e.getMessage());
            e.printStackTrace();
        }

        return messages;
    }

    // Get messages by user ID (for logged-in users to see their messages)
    public List<ContactMessage> getMessagesByUserId(int userId) {
        List<ContactMessage> messages = new ArrayList<>();
        String sql = "SELECT messageId, userId, senderName, senderEmail, subject, message, created_at " +
                "FROM ContactMessages WHERE userId = ? ORDER BY created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                ContactMessage message = new ContactMessage(
                        rs.getInt("messageId"),
                        rs.getInt("userId"),
                        rs.getString("senderName"),
                        rs.getString("senderEmail"),
                        rs.getString("subject"),
                        rs.getString("message"),
                        rs.getTimestamp("created_at")
                );
                messages.add(message);
            }

        } catch (SQLException e) {
            System.err.println("Error retrieving messages by user ID: " + e.getMessage());
            e.printStackTrace();
        }

        return messages;
    }

    // Delete message by ID (for admin)
    public boolean deleteMessage(int messageId) {
        String sql = "DELETE FROM ContactMessages WHERE messageId = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, messageId);
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting contact message: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Get message by ID
    public ContactMessage getMessageById(int messageId) {
        String sql = "SELECT messageId, userId, senderName, senderEmail, subject, message, created_at " +
                "FROM ContactMessages WHERE messageId = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, messageId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return new ContactMessage(
                        rs.getInt("messageId"),
                        rs.getObject("userId") != null ? rs.getInt("userId") : null,
                        rs.getString("senderName"),
                        rs.getString("senderEmail"),
                        rs.getString("subject"),
                        rs.getString("message"),
                        rs.getTimestamp("created_at")
                );
            }

        } catch (SQLException e) {
            System.err.println("Error retrieving message by ID: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }
}