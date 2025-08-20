package com.suren.dao;

import com.suren.model.User;
import com.suren.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet; // ✅ Import ResultSet
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    // Save new user
    public boolean saveUser(User user) {
        String sql = "INSERT INTO Users (username, password, name, email, contactNo, address, role) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());  // TODO: hash password
            ps.setString(3, user.getName());
            ps.setString(4, user.getEmail());
            ps.setString(5, user.getContactNo());
            ps.setString(6, user.getAddress());
            ps.setString(7, user.getRole());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Authenticate user for login
    public User login(String username, String password) {
        String sql = "SELECT * FROM Users WHERE username=? AND password=?";
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) { // ✅ now ResultSet is recognized
                if (rs.next()) { // ✅ next() works
                    return new User.UserBuilder()
                            .userId(rs.getInt("userId")) // ✅ getInt works
                            .username(rs.getString("username"))
                            .password(rs.getString("password"))
                            .name(rs.getString("name"))
                            .email(rs.getString("email"))
                            .contactNo(rs.getString("contactNo"))
                            .address(rs.getString("address"))
                            .role(rs.getString("role")) // ✅ include role
                            .build();
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }


    // Delete user by ID
    public boolean deleteUser(int userId) {
        String sql = "DELETE FROM Users WHERE userId=?";
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get all users
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM Users";

        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                User user = new User.UserBuilder()
                        .userId(rs.getInt("userId"))
                        .username(rs.getString("username"))
                        .password(rs.getString("password"))
                        .name(rs.getString("name"))
                        .email(rs.getString("email"))
                        .contactNo(rs.getString("contactNo"))
                        .address(rs.getString("address"))
                        .role(rs.getString("role"))
                        .build();

                users.add(user);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }
}
