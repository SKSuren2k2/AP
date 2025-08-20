<%@ page import="java.sql.*, com.pahanaedu.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String message = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        // Get form parameters
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contactNo = request.getParameter("contactNo");
        String address = request.getParameter("address");

        // Insert into Users table
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "INSERT INTO Users (username, password, name, email, contactNo, address) VALUES (?, ?, ?, ?, ?, ?)")) {

            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, name);
            ps.setString(4, email);
            ps.setString(5, contactNo);
            ps.setString(6, address);

            int result = ps.executeUpdate();
            if (result > 0) {
                message = "Customer registered successfully!";
            } else {
                message = "Registration failed! Please try again.";
            }

        } catch (SQLException e) {
            e.printStackTrace();
            message = "Error: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Register Customer</title>
    <style>
        body { margin:0; padding:0; font-family:'Poppins', sans-serif; background:#f4f6f8; display:flex; justify-content:center; align-items:center; min-height:100vh; }
        .wrapper { background:white; width:700px; padding:40px; border-radius:10px; box-shadow:0 4px 15px rgba(0,0,0,0.2); }
        h2 { text-align:center; color:#003DF6; margin-bottom:30px; }
        .input-box { margin-bottom:15px; }
        .input-box label { display:block; margin-bottom:5px; font-weight:bold; color:#555; }
        .input-box input { width:100%; padding:10px; border:1px solid #ccc; border-radius:5px; }
        .btn { width:100%; padding:12px; background:#003DF6; color:white; font-size:16px; border:none; border-radius:5px; cursor:pointer; margin-top:10px; }
        .btn:hover { background:#0056FF; }
        .message { text-align:center; margin-bottom:15px; color:green; font-weight:bold; }
    </style>
</head>
<body>
    <div class="wrapper">
        <h2>Register New Customer</h2>
        <% if (!message.isEmpty()) { %>
            <div class="message"><%= message %></div>
        <% } %>
        <form method="post">
            <div class="input-box">
                <label>Username</label>
                <input type="text" name="username" required>
            </div>
            <div class="input-box">
                <label>Password</label>
                <input type="password" name="password" required>
            </div>
            <div class="input-box">
                <label>Full Name</label>
                <input type="text" name="name" required>
            </div>
            <div class="input-box">
                <label>Email</label>
                <input type="email" name="email">
            </div>
            <div class="input-box">
                <label>Contact Number</label>
                <input type="text" name="contactNo">
            </div>
            <div class="input-box">
                <label>Address</label>
                <input type="text" name="address">
            </div>
            <button type="submit" class="btn">Register Customer</button>
        </form>
    </div>
</body>
</html>
