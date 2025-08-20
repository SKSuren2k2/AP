<%@ page import="java.util.*, java.text.SimpleDateFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="../components/adminHeader.jsp" %>

<main style="padding:40px; font-family:'Segoe UI', Tahoma, sans-serif; background:linear-gradient(135deg,#EEF2FF,#F9FAFB); min-height:100vh;">

    <h2 style="color:#1E3A8A; text-align:center; margin-bottom:40px; font-size:2.2em; font-weight:700; letter-spacing:1px;">
        📄 Invoice Details
    </h2>

    <%
        class Invoice {
            int invoiceId;
            String customerName;
            String email;
            String bookTitle;
            int quantity;
            double totalPrice;
            Date createdAt;

            Invoice(int id, String name, String email, String book, int qty, double total, Date date) {
                this.invoiceId = id; this.customerName = name; this.email = email;
                this.bookTitle = book; this.quantity = qty; this.totalPrice = total; this.createdAt = date;
            }
        }

        List<Invoice> invoices = new ArrayList<>();
        invoices.add(new Invoice(101, "John Doe", "john@example.com", "Java Basics", 2, 50.0, new Date()));
        invoices.add(new Invoice(102, "Jane Smith", "jane@example.com", "Python Fundamentals", 1, 30.0, new Date()));
        invoices.add(new Invoice(103, "Alice Lee", "alice@example.com", "ML with Java", 3, 90.0, new Date()));

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
    %>

    <!-- Grid Layout for Invoices -->
    <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(320px, 1fr)); gap:30px;">
        <%
            if(invoices.isEmpty()) {
        %>
            <p style="color:#6B7280; font-size:1.1em; text-align:center;">No invoices found.</p>
        <%
            } else {
                for(Invoice inv : invoices) {
        %>
            <div style="backdrop-filter:blur(14px); background:rgba(255,255,255,0.8);
                        border-radius:16px; box-shadow:0 8px 25px rgba(0,0,0,0.1);
                        overflow:hidden; transition:transform 0.25s ease, box-shadow 0.25s ease;">
                <!-- Header -->
                <div style="background:linear-gradient(135deg,#2563EB,#1E3A8A); padding:18px; color:white;">
                    <h4 style="margin:0; font-size:1.2em; font-weight:600;">Invoice #<%= inv.invoiceId %></h4>
                    <p style="margin:0; font-size:0.9em; opacity:0.9;">Issued: <%= sdf.format(inv.createdAt) %></p>
                </div>

                <!-- Body -->
                <div style="padding:20px; display:flex; flex-direction:column; gap:10px;">
                    <p style="margin:0; color:#111827;"><strong>👤 Customer:</strong> <%= inv.customerName %></p>
                    <p style="margin:0; color:#374151;"><strong>📧 Email:</strong> <%= inv.email %></p>
                    <p style="margin:0; color:#374151;"><strong>📚 Book:</strong> <%= inv.bookTitle %></p>
                    <p style="margin:0; color:#374151;"><strong>🔢 Quantity:</strong> <%= inv.quantity %></p>
                    <p style="margin:0; font-size:1.1em; font-weight:bold; color:#047857;">
                        💰 Total: $<%= inv.totalPrice %>
                    </p>
                </div>

                <!-- Footer -->
                <div style="display:flex; justify-content:space-between; gap:10px; padding:15px; background:#F3F4F6;">
                    <a href="viewInvoice.jsp?invoiceId=<%= inv.invoiceId %>"
                       style="background:#3B82F6; color:white; padding:8px 14px; border-radius:8px;
                              text-decoration:none; font-weight:600; flex:1; text-align:center;">
                        🔎 View
                    </a>
                    <a href="deleteInvoice.jsp?invoiceId=<%= inv.invoiceId %>"
                       style="background:#EF4444; color:white; padding:8px 14px; border-radius:8px;
                              text-decoration:none; font-weight:600; flex:1; text-align:center;"
                       onclick="return confirm('Are you sure you want to delete this invoice?');">
                        🗑️ Delete
                    </a>
                </div>
            </div>
        <%
                }
            }
        %>
    </div>

</main>

<style>
    /* Hover effect for cards */
    main div[style*="backdrop-filter"] {
        cursor:pointer;
    }
    main div[style*="backdrop-filter"]:hover {
        transform: translateY(-6px);
        box-shadow:0 12px 30px rgba(0,0,0,0.15);
    }

    /* Responsive */
    @media (max-width: 600px) {
        main { padding:20px; }
    }
</style>
