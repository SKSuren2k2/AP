<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="../components/header.jsp" %>

<main style="padding:60px 20px; background: linear-gradient(135deg, #E8F5E9, #E3F2FD); min-height:100vh; display:flex; flex-direction:column; align-items:center;">

    <!-- Page Title -->
    <h1 style="font-size:2.8em; color:#1B5E20; text-align:center; margin-bottom:40px; font-weight:700;">
        Contact <span style="color:#0D47A1;">Pahana Edu Bookshop</span>
    </h1>

    <!-- Contact Info Cards -->
    <section style="display:flex; flex-wrap:wrap; justify-content:center; gap:30px; margin-bottom:50px; max-width:1200px; width:100%;">
        <div style="flex:1; min-width:250px; background:#ffffff; padding:25px 20px; border-radius:12px; box-shadow:0 6px 20px rgba(0,0,0,0.1); text-align:center;">
            <h3 style="color:#1B5E20; margin-bottom:12px;">Our Address</h3>
            <p style="color:#333;">123, Main Street, Colombo 11, Sri Lanka</p>
        </div>
        <div style="flex:1; min-width:250px; background:#ffffff; padding:25px 20px; border-radius:12px; box-shadow:0 6px 20px rgba(0,0,0,0.1); text-align:center;">
            <h3 style="color:#1B5E20; margin-bottom:12px;">Email</h3>
            <p style="color:#333;">info@pahanaedu.lk</p>
        </div>
        <div style="flex:1; min-width:250px; background:#ffffff; padding:25px 20px; border-radius:12px; box-shadow:0 6px 20px rgba(0,0,0,0.1); text-align:center;">
            <h3 style="color:#1B5E20; margin-bottom:12px;">Phone</h3>
            <p style="color:#333;">+94 77 123 4567</p>
        </div>
    </section>

    <!-- Contact Form + Map Section -->
    <section style="display:flex; flex-wrap:wrap; justify-content:center; gap:40px; max-width:1200px; width:100%;">

       <!-- Contact Form with Success/Error Message Handling -->
       <div style="flex:1; min-width:320px; max-width:600px; background:#ffffff; padding:30px; border-radius:15px; box-shadow:0 6px 20px rgba(0,0,0,0.1);">
           <h3 style="color:#0D47A1; text-align:center; margin-bottom:20px;">Send Us a Message</h3>

           <!-- Success Message -->
           <% if (request.getAttribute("msgSuccess") != null) { %>
               <div style="background:#D4EDDA; color:#155724; padding:12px; border-radius:6px; margin-bottom:15px; border:1px solid #C3E6CB;">
                   <strong>✅ Success!</strong> <%= request.getAttribute("msgSuccess") %>
               </div>
           <% } %>

           <!-- Error Message -->
           <% if (request.getAttribute("msgError") != null) { %>
               <div style="background:#F8D7DA; color:#721C24; padding:12px; border-radius:6px; margin-bottom:15px; border:1px solid #F5C6CB;">
                   <strong>❌ Error!</strong> <%= request.getAttribute("msgError") %>
               </div>
           <% } %>

           <form action="<%=request.getContextPath()%>/sendContact" method="post" style="display:flex; flex-direction:column; gap:15px;">
               <input type="text" name="name" placeholder="Your Name" required
                      value="<%= request.getParameter("name") != null ? request.getParameter("name") : "" %>"
                      style="padding:12px; border-radius:6px; border:1px solid #ccc; font-size:1em;">

               <input type="email" name="email" placeholder="Your Email" required
                      value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>"
                      style="padding:12px; border-radius:6px; border:1px solid #ccc; font-size:1em;">

               <input type="text" name="subject" placeholder="Subject" required
                      value="<%= request.getParameter("subject") != null ? request.getParameter("subject") : "" %>"
                      style="padding:12px; border-radius:6px; border:1px solid #ccc; font-size:1em;">

               <textarea name="message" rows="6" placeholder="Your Message" required
                         style="padding:12px; border-radius:6px; border:1px solid #ccc; font-size:1em;"><%= request.getParameter("message") != null ? request.getParameter("message") : "" %></textarea>

               <button type="submit"
                       style="padding:14px; background-color:#1B5E20; color:white; border:none; border-radius:6px; font-size:1em; cursor:pointer; transition: 0.3s;">
                   Send Message
               </button>
           </form>
       </div>

        <!-- Google Map -->
        <div style="flex:1; min-width:320px; max-width:600px; border-radius:15px; overflow:hidden; box-shadow:0 6px 20px rgba(0,0,0,0.1);">
            <iframe
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3960.123456!2d79.861243!3d6.927079!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ae259f4f3f3f3f3%3A0xabcdef1234567890!2sPahana%20Edu%20Bookshop!5e0!3m2!1sen!2slk!4v1690000000000!5m2!1sen!2slk"
                width="100%" height="100%" style="min-height:420px; border:0;" allowfullscreen="" loading="lazy"></iframe>
        </div>

    </section>

</main>

<%@ include file="../components/footer.jsp" %>
<script>
// Clear form after successful submission
<% if (request.getAttribute("msgSuccess") != null) { %>
    // Clear the form after 3 seconds
    setTimeout(function() {
        document.querySelector('form').reset();
        // Also hide the success message
        const successMsg = document.querySelector('[style*="background:#D4EDDA"]');
        if (successMsg) {
            successMsg.style.display = 'none';
        }
    }, 3000);
<% } %>

// Add hover effect to submit button
document.querySelector('button[type="submit"]').addEventListener('mouseover', function() {
    this.style.backgroundColor = '#2E7D32';
});

document.querySelector('button[type="submit"]').addEventListener('mouseout', function() {
    this.style.backgroundColor = '#1B5E20';
});
</script>
<style>
    body {
        background-color: #E3F2FD;
        margin: 0;
        padding: 0;
        font-family: 'Poppins', sans-serif;
    }

    /* Responsive Layout */
    @media (max-width: 900px) {
        section > div {
            flex: 1 1 100%;
        }
    }

    form input, form textarea, form button {
        width: 100%;
        box-sizing: border-box;
    }

    form button:hover {
        background-color: #145A32;
        transform: scale(1.02);
        transition: 0.3s;
    }
</style>
