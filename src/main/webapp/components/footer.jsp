<%@ page contentType="text/html;charset=UTF-8" %>

<footer style="
    background: #1E293B;
    color: #E2E8F0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    padding: 50px 20px;
    border-top: 5px solid #3B82F6;
">

    <!-- Top Section: Logo / Brand -->
    <div style="text-align:center; margin-bottom:35px;">
        <h2 style="color:#60A5FA; font-weight:800; margin:0;">Pahana Edu Bookshop</h2>
        <p style="color:#94A3B8; margin:5px 0 0; font-style:italic;">Empowering knowledge, one book at a time</p>
    </div>

    <!-- Navigation Links -->
    <div style="text-align:center; margin-bottom:30px;">
        <a href="/sevlet-jsp/pages/home.jsp" style="color:#E2E8F0; margin:0 15px; text-decoration:none; font-weight:600;">Home</a>
        <a href="/sevlet-jsp/pages/about.jsp" style="color:#E2E8F0; margin:0 15px; text-decoration:none; font-weight:600;">About</a>
        <a href="/sevlet-jsp/pages/contact.jsp" style="color:#E2E8F0; margin:0 15px; text-decoration:none; font-weight:600;">Contact</a>
        <a href="/sevlet-jsp/pages/help.jsp" style="color:#E2E8F0; margin:0 15px; text-decoration:none; font-weight:600;">Help</a>
    </div>

    <!-- Contact Info -->
    <div style="display:flex; justify-content:center; flex-wrap:wrap; gap:50px; margin-bottom:30px; font-size:15px;">
        <div style="text-align:center;">
            <strong style="color:#3B82F6;">📞 Phone</strong>
            <p>+94 12345678</p>
        </div>
        <div style="text-align:center;">
            <strong style="color:#3B82F6;">✉️ Email</strong>
            <p><a href="mailto:info@pahanaedu.lk" style="color:#60A5FA; text-decoration:none;">info@pahanaedu.lk</a></p>
        </div>
        <div style="text-align:center;">
            <strong style="color:#3B82F6;">📍 Address</strong>
            <p>Main Street, Colombo 11, Sri Lanka</p>
        </div>
    </div>

    <!-- Social Links -->
    <div style="text-align:center; margin-bottom:30px;">
        <a href="#" style="margin:0 12px; color:#60A5FA; font-size:22px; text-decoration:none;">🔵</a>
        <a href="#" style="margin:0 12px; color:#60A5FA; font-size:22px; text-decoration:none;">🐦</a>
        <a href="#" style="margin:0 12px; color:#60A5FA; font-size:22px; text-decoration:none;">📘</a>
    </div>

    <!-- Copyright -->
    <p style="text-align:center; font-size:13px; color:#94A3B8;">&copy; 2025 Pahana Edu Bookshop. All Rights Reserved.</p>

</footer>

<style>
    footer a {
        transition: all 0.3s ease;
    }
    footer a:hover {
        color:#3B82F6;
        transform: scale(1.1);
    }

    @media (max-width: 768px) {
        footer div, footer p {
            font-size:14px;
        }
        footer a {
            display:inline-block;
            margin:8px 5px;
        }
    }

    @media (max-width: 480px) {
        footer div, footer p {
            font-size:13px;
        }
        footer a {
            display:block;
            margin:6px 0;
        }
        footer div[style*="display:flex"] {
            flex-direction:column;
            gap:20px;
        }
    }
</style>
