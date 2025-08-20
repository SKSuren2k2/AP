<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="../components/header.jsp" %>
<%@ page import="com.suren.dao.ContactMessageDAO" %>
<%
    ContactMessageDAO dao = new ContactMessageDAO();
    int messageCount = dao.getMessageCount();
%>

<main class="dashboard-container">

    <!-- Main Content -->
    <section class="main-content">
        <h2>Welcome Back </h2>

        <!-- Dashboard Cards -->
        <div class="cards">
          <%@ page import="com.suren.dao.InvoiceDAO" %>
          <%
              InvoiceDAO invoiceDAO = new InvoiceDAO();
              int orderCount = invoiceDAO.getInvoiceCount();
          %>

          <div class="card">
              <h3>Orders</h3>
              <p class="count"><%= orderCount %></p>
              <p>View your recent orders</p>
              <a href="orders.jsp" class="btn">Go</a>
          </div>

          <div class="card">
              <h3>Messages</h3>
              <p class="count"><%= messageCount %></p>
              <p>Check support messages</p>
              <a href="messages.jsp" class="btn">Go</a>
          </div>
        </div>
    </section>
</main>

<%@ include file="../components/footer.jsp" %>

<!-- CSS -->
<style>
    :root {
        --primary: #0066FF;
        --primary-dark: #0040B8;
        --bg-gradient: linear-gradient(135deg, #E3F2FD, #E8EAF6, #F3E5F5);
        --topbar-gradient: linear-gradient(90deg, #0040B8, #0066FF);
        --card-bg: #fff;
        --card-shadow: 0 6px 15px rgba(0,0,0,0.08);
        --text: #222;
    }

    body {
        margin:0;
        font-family: 'Poppins', sans-serif;
        background:var(--bg-gradient);   /* Gradient background for whole page */
        color:var(--text);
        min-height:100vh;
    }

    .dashboard-container {
        display:flex;
        flex-direction:column;
        min-height:65vh;
    }

    /* Slim Topbar with gradient */
    .topbar {
        width:100%;
        background:var(--topbar-gradient);
        padding:10px 20px;
        display:flex;
        justify-content:flex-start;
        box-shadow:0 2px 8px rgba(0,0,0,0.15);
    }
    .topbar nav {
        display:flex;
        gap:15px;
    }
    .topbar nav a {
        color:white;
        text-decoration:none;
        padding:6px 12px;
        border-radius:4px;
        transition:all 0.3s;
        font-size:14px;
    }
    .topbar nav a:hover {
        background:white;
        color:var(--primary);
        font-weight:500;
    }

    /* Main */
    .main-content {
        flex:1;
        padding:30px;
        background: rgba(255,255,255,0.6); /* semi-transparent for depth */
        border-radius:12px;
        margin:20px;
        backdrop-filter: blur(6px);
    }
    .main-content h2 {
        margin-bottom:25px;
        font-size:22px;
        font-weight:600;
    }

    /* Cards */
    .cards {
        display:flex;
        flex-wrap:wrap;
        gap:25px;
    }
    .card {
        flex:1;
        min-width:220px;
        background:var(--card-bg);
        padding:20px;
        border-radius:12px;
        box-shadow:var(--card-shadow);
        text-align:center;
        transition:transform 0.3s, box-shadow 0.3s;
    }
    .card:hover {
        transform:translateY(-4px);
        box-shadow:0 10px 20px rgba(0,0,0,0.12);
    }
    .card h3 {
        color:var(--primary);
        margin-bottom:10px;
        font-size:17px;
    }
    .card .count {
        font-size:2em;
        font-weight:bold;
        margin-bottom:8px;
    }
    .btn {
        display:inline-block;
        margin-top:12px;
        padding:8px 16px;
        background:var(--primary);
        color:white;
        border-radius:6px;
        text-decoration:none;
        transition:all 0.3s;
        font-size:14px;
    }
    .btn:hover {
        background:var(--primary-dark);
    }

    /* Responsive */
    @media (max-width: 768px) {
        .topbar {
            flex-direction:column;
            align-items:flex-start;
            gap:6px;
        }
        .main-content {
            padding:20px;
        }
        .cards {
            flex-direction:column;
        }
    }
</style>