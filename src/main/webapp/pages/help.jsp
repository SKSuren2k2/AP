<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="../components/header.jsp" %>

<main style="padding:50px 20px; max-width:1000px; margin:50px auto; background:linear-gradient(135deg, #e0e7ff, #f5f7fa); border-radius:15px; box-shadow:0 8px 20px rgba(0,0,0,0.1);">

    <!-- Page Title -->
    <h2 style="text-align:center; color:#1E40AF; margin-bottom:50px; font-size:2.5em; font-weight:700;">
        Help & Support
    </h2>

    <!-- FAQ Section -->
    <section style="margin-bottom:60px;">
        <h3 style="color:#1E3A8A; margin-bottom:25px; font-size:1.5em; text-align:center;">Frequently Asked Questions</h3>
        <div style="display:flex; flex-direction:column; gap:20px;">
            <div class="faq-card">
                <p class="faq-question">Q: How can I place an order?</p>
                <p class="faq-answer">A: Browse our collection, click "Buy Now" , then proceed to checkout to complete your order.</p>
            </div>
            <div class="faq-card">
                <p class="faq-question">Q: What payment methods are accepted?</p>
                <p class="faq-answer">A: We accept credit/debit cards, PayPal, and cash on delivery.</p>
            </div>
            <div class="faq-card">
                <p class="faq-question">Q: Can I track my order?</p>
                <p class="faq-answer">A: Yes! After placing an order, go to "My Orders" in your dashboard to track its status.</p>
            </div>
        </div>
    </section>

    <!-- Contact Support -->
    <section style="text-align:center;">
        <h3 style="color:#1E3A8A; margin-bottom:20px; font-size:1.5em;">Need More Help?</h3>
        <p style="color:#334155; margin-bottom:25px; font-size:1.1em;">If your question isn’t answered above, please reach out to our support team. We’re happy to assist you!</p>
        <a href="contact.jsp" class="contact-btn">Contact Support</a>
    </section>

</main>

<%@ include file="../components/footer.jsp" %>

<style>
    body {
        background-color: #C7D2FE; /* softer lavender-blue background */
        margin: 0;
        font-family: 'Poppins', sans-serif;
    }

    .faq-card {
        background-color: #ffffff;
        border-radius: 12px;
        padding: 20px 25px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.08);
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .faq-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.12);
    }

    .faq-question {
        font-weight: 600;
        color: #1E40AF;
        margin-bottom: 10px;
        font-size: 1.1em;
    }

    .faq-answer {
        color: #475569;
        font-size: 1em;
        line-height: 1.6;
    }

    .contact-btn {
        padding: 14px 28px;
        background: #1E40AF;
        color: #fff;
        border-radius: 8px;
        font-weight: 600;
        text-decoration: none;
        transition: all 0.3s;
        display: inline-block;
    }

    .contact-btn:hover {
        background: #1E3A8A;
        transform: translateY(-2px);
        box-shadow: 0 6px 12px rgba(0,0,0,0.1);
    }

    /* Responsive */
    @media (max-width: 768px) {
        main {
            padding: 30px 15px;
        }
        .faq-card {
            padding: 18px 20px;
        }
    }

    @media (max-width: 480px) {
        main {
            padding: 20px 10px;
        }
        h2 {
            font-size: 2em;
        }
        h3 {
            font-size: 1.3em;
        }
    }
</style>
