<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*,com.suren.dao.UserDAO,com.suren.model.User" %>
<%@ include file="../components/adminHeader.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Customers</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f8fafc;
            padding: 20px;
        }
        h2 {
            color: #0f172a;
            text-align: center;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background: #fff;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        table th, table td {
            border: 1px solid #e2e8f0;
            padding: 12px;
            text-align: center;
        }
        table th {
            background: #0f172a;
            color: white;
        }
        table tr:nth-child(even) {
            background: #f1f5f9;
        }
        .btn-delete {
            background: #dc2626;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            cursor: pointer;
        }
        .btn-delete:hover {
            background: #b91c1c;
        }
    </style>
</head>
<body>

    <h2>Manage Customers</h2>

    <%
        UserDAO userDAO = new UserDAO();
        List<User> users = userDAO.getAllUsers();
    %>

    <table>
        <thead>
            <tr>
                <th>User ID</th>
                <th>Username</th>
                <th>Name</th>
                <th>Email</th>
                <th>Contact No</th>
                <th>Address</th>
                <th>Role</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (users != null && !users.isEmpty()) {
                    for (User u : users) {
            %>
                <tr>
                    <td><%= u.getUserId() %></td>
                    <td><%= u.getUsername() %></td>
                    <td><%= u.getName() %></td>
                    <td><%= u.getEmail() %></td>
                    <td><%= u.getContactNo() %></td>
                    <td><%= u.getAddress() %></td>
                    <td><%= u.getRole() %></td>
                    <td>
                        <form action="../DeleteUserServlet" method="post" style="display:inline;">
                            <input type="hidden" name="userId" value="<%= u.getUserId() %>">
                            <button type="submit" class="btn-delete" onclick="return confirm('Are you sure you want to delete this user?');">Delete</button>
                        </form>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="8">No customers found.</td>
                </tr>
            <%
                }
            %>
        </tbody>
    </table>

</body>
</html>
