package com.suren.dao;

import com.suren.model.Invoice;
import com.suren.model.InvoiceDetail;

import java.sql.*;

public class InvoiceDAO {
    private final Connection conn;

    public InvoiceDAO(Connection conn) {
        this.conn = conn;
    }

    public int createInvoice(Invoice invoice) {
        String sql = "INSERT INTO InvoiceUsers (userId, total, discount, finalAmount) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, invoice.getUserId());
            stmt.setBigDecimal(2, invoice.getTotal());
            stmt.setBigDecimal(3, invoice.getDiscount());
            stmt.setBigDecimal(4, invoice.getFinalAmount());
            stmt.executeUpdate();

            ResultSet rs = stmt.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public void addInvoiceDetail(InvoiceDetail detail) {
        String sql = "INSERT INTO InvoiceDetails (invoiceId, bookId, quantity, price) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, detail.getInvoiceId());
            stmt.setInt(2, detail.getBookId());
            stmt.setInt(3, detail.getQuantity());
            stmt.setBigDecimal(4, detail.getPrice());
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
