<%@ page session="true" %>
<%@ page import="java.util.List" %>
<%@ page import="com.suren.model.Book" %>
<%@ page import="com.suren.facade.BookFacade" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="../components/header.jsp" %>

<%
    BookFacade bookFacade = null;
    List<Book> books = null;
    String errorMessage = "";

    try {
        bookFacade = new BookFacade();
        books = bookFacade.getAllBooks();
    } catch (Exception e) {
        errorMessage = "Error loading books: " + e.getMessage();
        e.printStackTrace();
    }
%>

<main class="books-page">
    <div class="container">
        <h1 class="page-title">Our Book Collection</h1>

        <% if (!errorMessage.isEmpty()) { %>
            <div class="error-message">
                <p>⚠️ <%= errorMessage %></p>
                <p>Please check your database connection and try again.</p>
            </div>
        <% } %>

        <% if (books != null && !books.isEmpty()) { %>
            <section class="books-grid">
                <% for(Book book : books) { %>
                    <div class="book-card">
                        <div class="book-image-container">
                            <img src="<%= request.getContextPath() %>/assets/images/<%= book.getImageName() != null ? book.getImageName() : "default-book.jpg" %>"
                                 alt="<%= book.getTitle() %>"
                                 onerror="this.src='<%= request.getContextPath() %>/assets/images/default-book.jpg'">
                        </div>
                        <div class="book-details">
                            <h3><%= book.getTitle() %></h3>
                            <p class="author">✍️ <%= book.getAuthor() %></p>
                            <p class="category">📘 <%= book.getCategory() %></p>
                            <p class="price">Rs <%= String.format("%.2f", book.getPrice()) %></p>
                            <p class="stock">📦 Stock: <%= book.getStock() %></p>
                            <% if (book.getStock() > 0) { %>
                                <a href="#" class="buy-now-btn"
                                   data-bookid="<%= book.getId() %>"
                                   data-title="<%= book.getTitle() %>"
                                   data-price="<%= book.getPrice() %>">
                                   Buy Now
                                </a>
                            <% } else { %>
                                <button class="out-of-stock-btn" disabled>Out of Stock</button>
                            <% } %>
                        </div>
                    </div>
                <% } %>
            </section>
        <% } else if (errorMessage.isEmpty()) { %>
            <div class="no-books-message">
                <div class="no-books-content">
                    <h2>📚 No Books Available</h2>
                    <p>We're currently updating our inventory. Please check back later!</p>
                    <a href="<%= request.getContextPath() %>/admin/addBook.jsp" class="add-books-link">Add Books (Admin)</a>
                </div>
            </div>
        <% } %>
    </div>
</main>

<%@ include file="../components/footer.jsp" %>

<style>
.books-page { padding:50px 20px; background:linear-gradient(135deg,#FCE4EC,#E3F2FD); min-height:100vh; }
.container { max-width:1200px; margin:0 auto; }
.page-title { text-align:center; font-size:2.5em; color:#1E3A8A; margin-bottom:40px; font-weight:700; }
.error-message { background:#FEE2E2; border:2px solid #FCA5A5; border-radius:12px; padding:20px; margin-bottom:30px; text-align:center; }
.books-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(280px,1fr)); gap:30px; }
.book-card { background:#fff; border-radius:16px; padding:20px; text-align:center; box-shadow:0 6px 20px rgba(0,0,0,0.12); transition:0.3s; border:1px solid #E5E7EB; }
.book-card:hover { transform:translateY(-8px); box-shadow:0 12px 28px rgba(0,0,0,0.18); }
.book-image-container img { width:100%; height:260px; object-fit:cover; border-radius:12px; }
.book-details h3 { font-size:1.3em; color:#1E3A8A; font-weight:700; margin:15px 0 8px; }
.book-details .price { font-size:1.2em; font-weight:bold; color:#DC2626; margin-bottom:5px; }
.buy-now-btn { display:inline-block; padding:12px 24px; background:linear-gradient(90deg,#2563EB,#3B82F6); color:#fff; border-radius:10px; text-decoration:none; font-weight:600; transition:0.3s; border:none; cursor:pointer; }
.buy-now-btn:hover { background:linear-gradient(90deg,#1D4ED8,#2563EB); transform:scale(1.05); }
.out-of-stock-btn { padding:12px 24px; background:#9CA3AF; color:#fff; border-radius:10px; border:none; font-weight:600; cursor:not-allowed; opacity:0.7; }

/* Invoice Modal */
.invoice-modal { position:fixed; top:0; left:0; right:0; bottom:0; background:rgba(0,0,0,0.6); display:flex; justify-content:center; align-items:center; z-index:1000; }
.invoice-modal-content { background:#fff; padding:25px; border-radius:15px; width:90%; max-width:600px; text-align:center; position:relative; }
.close-modal { position:absolute; top:15px; right:20px; font-size:1.5rem; cursor:pointer; }
.invoice-totals { margin-top:20px; text-align:right; }
.invoice-totals p { font-weight:600; margin:5px 0; }
.close-btn, .print-btn { margin-top:20px; padding:10px 25px; border:none; color:white; border-radius:10px; cursor:pointer; }
.close-btn { background:#2563EB; }
.print-btn { background:#16A34A; }

/* Quantity input */
.quantity-input { width:50px; text-align:center; font-weight:bold; margin:0 5px; }
.quantity-controls { display:flex; justify-content:center; align-items:center; margin:10px 0; }
.quantity-controls button { padding:5px 10px; font-weight:bold; border:none; border-radius:5px; cursor:pointer; }
.quantity-controls button:hover { background:#E0E0E0; }
</style>

<div id="invoiceModal" class="invoice-modal" style="display:none;">
  <div class="invoice-modal-content">
    <span class="close-modal">&times;</span>
    <h2>Invoice Preview</h2>
    <table id="invoiceTable" style="width:100%; border-collapse:collapse;">
      <thead>
        <tr>
          <th style="border-bottom:1px solid #ccc; padding:10px;">Book Title</th>
          <th style="border-bottom:1px solid #ccc; padding:10px;">Price (Rs)</th>
          <th style="border-bottom:1px solid #ccc; padding:10px;">Quantity</th>
          <th style="border-bottom:1px solid #ccc; padding:10px;">Total (Rs)</th>
        </tr>
      </thead>
      <tbody></tbody>
    </table>
    <div class="invoice-totals">
      <p>Subtotal: Rs <span id="modalSubtotal">0.00</span></p>
      <p>Tax (0%): Rs <span id="modalTax">0.00</span></p>
      <p><strong>Grand Total: Rs <span id="modalGrandTotal">0.00</span></strong></p>
    </div>
    <button class="close-btn">Close</button>
    <button class="print-btn" onclick="printInvoice()">🖨️ Print Invoice</button>
  </div>
</div>

<script>
let currentBook = null;

document.querySelectorAll('.buy-now-btn').forEach(btn => {
  btn.addEventListener('click', function(e) {
    e.preventDefault();

    const bookTitle = this.dataset.title;
    const bookPrice = parseFloat(this.dataset.price);
    currentBook = { title: bookTitle, price: bookPrice, quantity: 1 };

    renderInvoice();
    document.getElementById('invoiceModal').style.display = 'flex';
  });
});

function renderInvoice() {
  const tbody = document.querySelector('#invoiceTable tbody');
  tbody.innerHTML = `<tr>
    <td>${currentBook.title}</td>
    <td>${currentBook.price.toFixed(2)}</td>
    <td>
      <div class="quantity-controls">
        <button onclick="changeQuantity(-1)">-</button>
        <input type="text" class="quantity-input" value="${currentBook.quantity}" readonly>
        <button onclick="changeQuantity(1)">+</button>
      </div>
    </td>
    <td>${(currentBook.price * currentBook.quantity).toFixed(2)}</td>
  </tr>`;

  updateTotals();
}

function changeQuantity(delta) {
  currentBook.quantity += delta;
  if(currentBook.quantity < 1) currentBook.quantity = 1;
  renderInvoice();
}

function updateTotals() {
  const subtotal = currentBook.price * currentBook.quantity;
  const tax = 0;
  const grandTotal = subtotal + tax;

  document.getElementById('modalSubtotal').textContent = subtotal.toFixed(2);
  document.getElementById('modalTax').textContent = tax.toFixed(2);
  document.getElementById('modalGrandTotal').textContent = grandTotal.toFixed(2);
}

// Close modal
document.querySelector('.close-modal').addEventListener('click', () => {
  document.getElementById('invoiceModal').style.display = 'none';
});
document.querySelector('.close-btn').addEventListener('click', () => {
  document.getElementById('invoiceModal').style.display = 'none';
});
window.addEventListener('click', (e) => {
  if(e.target.id==='invoiceModal') document.getElementById('invoiceModal').style.display='none';
});

// Print invoice
function printInvoice() {
    const modalContent = document.querySelector('.invoice-modal-content').cloneNode(true);
    modalContent.querySelector('.close-modal')?.remove();
    modalContent.querySelector('.close-btn')?.remove();
    modalContent.querySelector('.print-btn')?.remove();

    const printWindow = window.open('', '', 'width=800,height=600');
    printWindow.document.write(`
      <html>
      <head>
        <title>Invoice</title>
        <style>
          body { font-family: sans-serif; padding: 20px; }
          table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
          th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
          .invoice-totals p { font-weight: 600; margin: 5px 0; text-align: right; }
          h2 { text-align: center; }
        </style>
      </head>
      <body>
        ${modalContent.outerHTML}
      </body>
      </html>
    `);
    printWindow.document.close();
    printWindow.focus();
    printWindow.print();
    printWindow.close();
}
</script>
