<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Date" %>
<%@ include file="../components/adminHeader.jsp" %>

<main style="padding:40px; font-family:Arial, sans-serif; background:#F3F4F6; min-height:100vh;">

    <h2 style="color:#1E40AF; text-align:center; margin-bottom:40px; font-size:2em; font-weight:600;">
        Admin Help & Support
    </h2>

    <!-- FAQ Section -->
    <section style="display:flex; flex-wrap:wrap; gap:25px; justify-content:center; margin-bottom:50px;">
        <%
            class FAQ {
                String question;
                String answer;
                FAQ(String q, String a){ question=q; answer=a; }
            }

            FAQ[] faqs = {
                new FAQ("How do I add a new book?", "Go to 'Manage Books' and fill the 'Add Book' form, then click Add."),
                new FAQ("How do I update a customer?", "Go to 'Manage Customers', click Edit, update details, and save."),
                new FAQ("How to track orders?", "Navigate to 'Invoices' to view all order details and statuses."),
                new FAQ("How to contact support?", "Email support@pahanaedu.lk or use the contact form on the website."),
                new FAQ("How to delete an invoice?", "Go to 'Invoices', click Delete on the selected invoice, and confirm.")
            };

            for(FAQ faq : faqs) {
        %>
            <div style="background:white; width:320px; border-radius:12px; box-shadow:0 6px 18px rgba(0,0,0,0.1); overflow:hidden; display:flex; flex-direction:column;">
                <div style="padding:20px; flex-grow:1;">
                    <p style="margin:0 0 10px 0; color:#1E40AF; font-weight:bold;"><%= faq.question %></p>
                    <p style="margin:0; color:#4B5563;"><%= faq.answer %></p>
                </div>
            </div>
        <%
            }
        %>
    </section>

    <!-- Contact Support -->
    <section style="text-align:center; margin-top:20px;">
        <h3 style="color:#1E40AF; margin-bottom:20px;">Need More Help?</h3>
        <p style="color:#4B5563; margin-bottom:20px;">If your question isn’t answered above, reach out to our support team.</p>
        <a href="contact.jsp"
           style="background:#3B82F6; color:white; padding:12px 20px; border-radius:8px; text-decoration:none; font-weight:bold;">
            Contact Support
        </a>
    </section>

</main>

<style
