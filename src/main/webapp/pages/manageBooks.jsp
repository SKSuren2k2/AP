<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.suren.dao.BookDAO" %>
<%@ page import="com.suren.model.Book" %>
<%@ page import="java.util.List" %>
<%@ include file="../components/adminHeader.jsp" %>

<%
    BookDAO bookDAO = new BookDAO();
    String message = "";

    // Handle Add Book form submission
    if("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String category = request.getParameter("category");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock = 0;
            try {
                stock = Integer.parseInt(request.getParameter("stock"));
            } catch (NumberFormatException e) {
                stock = 0;
            }
            String imageName = request.getParameter("image");

            Book newBook = new Book(0, title, author, category, price, stock, imageName);
            boolean success = bookDAO.addBook(newBook);
            message = success ? "Book added successfully ✅" : "Failed to add book ❌";

        } catch (Exception e) {
            message = "Error: " + e.getMessage();
            e.printStackTrace();
        }
    }

    // Retrieve updated book list
    List<Book> books = null;
    try {
        books = bookDAO.getAllBooks();
    } catch(Exception e) {
        e.printStackTrace();
    }
%>

<main style="padding:40px; min-height:100vh; background:#E5E7EB;">
    <h2 style="text-align:center; color:#1E40AF; margin-bottom:40px; font-size:2.2em; font-weight:600;">
        Admin Dashboard - Manage Books
    </h2>

    <% if(!message.isEmpty()) { %>
        <p style="text-align:center; color:<%=message.contains("success")?"green":"red"%>; font-weight:bold;"><%=message%></p>
    <% } %>

    <!-- Add Book Form -->
    <div style="max-width:700px; margin:0 auto 60px; background:white; padding:30px; border-radius:12px; box-shadow:0 8px 20px rgba(0,0,0,0.1);">
        <h3 style="color:#1E3A8A; margin-bottom:25px; text-align:center;">Add New Book</h3>
        <form action="" method="post" style="display:flex; flex-direction:column; gap:15px;">
            <input type="text" name="title" placeholder="Book Title" required style="padding:12px; border-radius:8px; border:1px solid #ccc;">
            <input type="text" name="author" placeholder="Author" style="padding:12px; border-radius:8px; border:1px solid #ccc;">
            <input type="text" name="category" placeholder="Category" required style="padding:12px; border-radius:8px; border:1px solid #ccc;">
            <input type="number" step="0.01" name="price" placeholder="Price" required style="padding:12px; border-radius:8px; border:1px solid #ccc;">
            <input type="number" name="stock" placeholder="Stock" style="padding:12px; border-radius:8px; border:1px solid #ccc;">
            <input type="text" name="image" placeholder="Image URL" required style="padding:12px; border-radius:8px; border:1px solid #ccc;">
            <button type="submit" style="padding:14px; background:#1E40AF; color:white; border:none; border-radius:8px; font-weight:bold; cursor:pointer;">
                Add Book
            </button>
        </form>
    </div>

    <!-- Books Grid -->
    <div style="display:flex; flex-wrap:wrap; gap:25px; justify-content:center;">
        <%
            if (books != null) {
                for(Book book : books) {
        %>
        <div style="background:white; width:250px; border-radius:12px; box-shadow:0 6px 18px rgba(0,0,0,0.1); overflow:hidden; display:flex; flex-direction:column; justify-content:space-between;">
            <img src="<%=book.getImageName()%>" alt="<%=book.getTitle()%>" style="width:100%; height:180px; object-fit:cover;">
            <div style="padding:15px; flex-grow:1; display:flex; flex-direction:column; justify-content:space-between;">
                <h4 style="margin:0 0 8px; color:#1E3A8A; font-size:1.1em;"><%=book.getTitle()%></h4>
                <p style="margin:0 0 6px; color:#6B7280;">Category: <%=book.getCategory()%></p>
                <p style="margin:0 0 6px; color:#6B7280;">Author: <%=book.getAuthor()%></p>
                <p style="margin:0 0 12px; font-weight:bold; color:#111827;">Rs <%=book.getPrice()%></p>
                <p style="margin:0 0 12px; color:#6B7280;">Stock: <%=book.getStock()%></p>
            </div>
        </div>
        <%
                }
            }
        %>
    </div>
</main>

<%@ include file="../components/footer.jsp" %>
