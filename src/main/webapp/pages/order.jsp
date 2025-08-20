<%@ page import="java.util.List" %>
<%@ page import="com.suren.model.Order" %>
<%@ page import="com.suren.facade.OrderFacade" %>
<%
    OrderFacade facade = new OrderFacade();
    List<Order> orders = facade.viewAllOrders();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Orders</title>
</head>
<body>
    <h2>Place New Order</h2>
    <form action="../OrderController" method="post">
        <input type="hidden" name="action" value="placeOrder">
        User ID: <input type="text" name="userId"><br>
        Book ID: <input type="text" name="bookId"><br>
        Quantity: <input type="number" name="quantity"><br>
        Price per unit: <input type="text" name="price"><br>
        <button type="submit">Place Order</button>
    </form>

    <h2>All Orders</h2>
    <table border="1">
        <tr>
            <th>Order ID</th>
            <th>User ID</th>
            <th>Book ID</th>
            <th>Quantity</th>
            <th>Total Price</th>
            <th>Order Date</th>
        </tr>
        <%
            for (Order order : orders) {
        %>
        <tr>
            <td><%= order.getOrderId() %></td>
            <td><%= order.getUserId() %></td>
            <td><%= order.getBookId() %></td>
            <td><%= order.getQuantity() %></td>
            <td><%= order.getTotalPrice() %></td>
            <td><%= order.getOrderDate() %></td>
        </tr>
        <% } %>
    </table>
</body>
</html>
