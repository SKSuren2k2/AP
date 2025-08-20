<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
%>

<header style="
    background: linear-gradient(90deg, #0f172a, #1e293b);
    color: #F8FAFC;
    padding: 15px 40px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-bottom: 3px solid #14b8a6;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
">
    <!-- Left: Logo / Site Name -->
    <div style="font-size:22px; font-weight:700; letter-spacing:1px; color:#22d3ee;">
        Admin
    </div>

    <!-- Center: Navigation -->
    <nav style="flex:1; text-align:center;">
        <a href="<%= request.getContextPath() %>/pages/admin.jsp"
           style="color:#F8FAFC; margin:0 20px; text-decoration:none; font-weight:500; transition:0.3s;"
           onmouseover="this.style.color='#22d3ee';"
           onmouseout="this.style.color='#F8FAFC';">Dashboard</a>
        <a href="<%= request.getContextPath() %>/pages/manageBooks.jsp"
           style="color:#F8FAFC; margin:0 20px; text-decoration:none; font-weight:500; transition:0.3s;"
           onmouseover="this.style.color='#22d3ee';"
           onmouseout="this.style.color='#F8FAFC';">Manage Books</a>
        <a href="<%= request.getContextPath() %>/pages/manageCustomers.jsp"
           style="color:#F8FAFC; margin:0 20px; text-decoration:none; font-weight:500; transition:0.3s;"
           onmouseover="this.style.color='#22d3ee';"
           onmouseout="this.style.color='#F8FAFC';">Customers</a>
        <a href="<%= request.getContextPath() %>/pages/manageInvoices.jsp"
           style="color:#F8FAFC; margin:0 20px; text-decoration:none; font-weight:500; transition:0.3s;"
           onmouseover="this.style.color='#22d3ee';"
           onmouseout="this.style.color='#F8FAFC';">Invoices</a>
    </nav>

    <!-- Right: User / Logout / Help -->
    <div style="display:flex; align-items:center;">
        <% if (username != null) { %>
            <span style="
                margin-right:20px;
                background: rgba(34,211,238,0.15);
                padding:5px 10px;
                border-radius:6px;
                font-weight:500;
                color:#22d3ee;
            ">👤 <%= username %></span>
        <% } %>
        <a href="<%= request.getContextPath() %>/LogoutServlet"
           style="
                background:#ef4444;
                color:white;
                padding:6px 12px;
                border-radius:6px;
                text-decoration:none;
                margin-right:15px;
                font-weight:500;
                transition:0.3s;
           "
           onmouseover="this.style.background='#dc2626';"
           onmouseout="this.style.background='#ef4444';">
           Logout
        </a>
        <a href="<%= request.getContextPath() %>/pages/adminHelp.jsp"
           style="
                color:white;
                background:#14b8a6;
                padding:6px 12px;
                border-radius:6px;
                text-decoration:none;
                font-weight:500;
                transition:0.3s;
           "
           onmouseover="this.style.background='#0d9488';"
           onmouseout="this.style.background='#14b8a6';">
           Help
        </a>
    </div>
</header>
<hr style="border:none; height:2px; background:#14b8a6; margin:0;"/>
