package com.suren.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static DBConnection instance;
    private static Connection connection;

    // Database configuration - UPDATE THESE WITH YOUR ACTUAL DATABASE DETAILS
    private static final String URL = "jdbc:mysql://localhost:3306/bookshop?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    // Private constructor
    private DBConnection() throws SQLException {
        try {
            // Load MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            this.connection = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("✅ Database connection established successfully!");
        } catch (ClassNotFoundException e) {
            System.err.println("❌ MySQL Driver not found: " + e.getMessage());
            System.err.println("Make sure you have added mysql-connector-java to your project dependencies");
            throw new SQLException("Database driver not found", e);
        } catch (SQLException e) {
            System.err.println("❌ Database connection failed: " + e.getMessage());
            System.err.println("Please check:");
            System.err.println("1. MySQL server is running");
            System.err.println("2. Database 'bookshop' exists");
            System.err.println("3. Username and password are correct");
            System.err.println("4. Port 3306 is accessible");
            throw e;
        }
    }

    // Get singleton instance
    public static DBConnection getInstance() throws SQLException {
        if (instance == null || connection == null || connection.isClosed()) {
            instance = new DBConnection();
        }
        return instance;
    }

    // Get database connection
    public static Connection getConnection() throws SQLException {
        if (instance == null || connection == null || connection.isClosed()) {
            getInstance();
        }
        return connection;
    }

    // Test connection method
    public static boolean testConnection() {
        try (Connection testConn = getConnection()) {
            System.out.println("✅ Database connection test: SUCCESS");
            return true;
        } catch (SQLException e) {
            System.err.println("❌ Database connection test: FAILED - " + e.getMessage());
            return false;
        }
    }

    // Close connection
    public static void closeConnection() {
        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
                System.out.println("Database connection closed.");
            }
        } catch (SQLException e) {
            System.err.println("Error closing database connection: " + e.getMessage());
        }
    }
}