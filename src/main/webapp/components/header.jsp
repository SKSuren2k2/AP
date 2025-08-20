<%@ page session="true" %>
<%
    // Get current user object from session
    com.suren.model.User currentUser = (com.suren.model.User) session.getAttribute("currentUser");
    String username = "User"; // default username
    if(currentUser != null && currentUser.getUsername() != null){
        username = currentUser.getUsername();
    }
    String initial = username.substring(0,1).toUpperCase();
%>

<header style="background:#00194C; color:#FFFFFF; padding:15px 30px; display:flex; align-items:center; justify-content:space-between; position:relative;">
    <!-- Left: Site Name -->
    <div style="font-size:20px; font-weight:bold;">
        Pahana
    </div>

    <!-- Center: Navigation -->
    <nav style="flex:1; text-align:center;">
        <a href="<%= request.getContextPath() %>/pages/customerDashboard.jsp" style="color:#FFFFFF; margin:0 15px; text-decoration:none;">Dashboard</a>
        <a href="<%= request.getContextPath() %>/pages/about.jsp" style="color:#FFFFFF; margin:0 15px; text-decoration:none;">About</a>
        <a href="<%= request.getContextPath() %>/pages/contact.jsp" style="color:#FFFFFF; margin:0 15px; text-decoration:none;">Contact</a>
    </nav>

    <!-- Right: Profile Initial with Dropdown -->
    <div style="position:relative;">
        <!-- Circle with initial -->
        <div id="profileImage"
             style="width:40px; height:40px; border-radius:50%; background:#FF4C4C; color:#fff; display:flex; align-items:center; justify-content:center; font-weight:bold; cursor:pointer;">
            <%= initial %>
        </div>

        <!-- Dropdown Menu -->
        <div id="profileDropdown" style="display:none; position:absolute; right:0; top:50px; background:#fff; color:#333; border-radius:8px; box-shadow:0 4px 10px rgba(0,0,0,0.2); min-width:150px; overflow:hidden; z-index:100;">
            <a href="<%= request.getContextPath() %>/pages/profile.jsp" style="display:block; padding:10px 15px; text-decoration:none; color:#333; border-bottom:1px solid #eee;">Profile</a>
            <a href="<%= request.getContextPath() %>/pages/help.jsp" style="display:block; padding:10px 15px; text-decoration:none; color:#333; border-bottom:1px solid #eee;">Help</a>
            <a href="<%= request.getContextPath() %>/LogoutServlet" style="display:block; padding:10px 15px; text-decoration:none; color:#FF4C4C;">Logout</a>
        </div>
    </div>
</header>
<hr/>

<script>
    const profileImage = document.getElementById('profileImage');
    const profileDropdown = document.getElementById('profileDropdown');

    profileImage.addEventListener('click', () => {
        profileDropdown.style.display = (profileDropdown.style.display === "block") ? "none" : "block";
    });

    document.addEventListener('click', function(event) {
        if (!profileImage.contains(event.target) && !profileDropdown.contains(event.target)) {
            profileDropdown.style.display = "none";
        }
    });
</script>
