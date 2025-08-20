<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="../components/header.jsp" %>

<main style="padding:5px 5px; background: linear-gradient(135deg, #E3F2FD, #FFF3E0); min-height:100vh; display:flex; flex-direction:column; align-items:center;">

    <!-- Page Title -->
    <h1 style="font-size:3em; color:#1565C0; margin-bottom:20px; font-weight:800; text-align:center;">
        About <span style="color:#FF6F00;"></span>
    </h1>

    <!-- Intro Section with Card Style -->
    <section style="background:#FFFFFF; padding:40px 30px; border-radius:20px; box-shadow:0 8px 25px rgba(0,0,0,0.15); max-width:1000px; width:90%; font-size:1.15em; color:#424242; line-height:1.8; text-align:justify;">

        <p>
            Welcome to <strong>Pahana Edu Bookshop</strong> – your ultimate destination for top-quality educational books, stationery, and learning materials. Our goal is to support students, educators, and lifelong learners by providing resources that spark curiosity and foster knowledge.
        </p>

        <p>
            Our streamlined online billing and management system ensures a smooth shopping experience for both individual buyers and institutions. We pride ourselves on delivering efficient service, building trust, and maintaining long-term relationships with our customers.
        </p>

        <p>
            Explore our wide range of products, discover new learning resources, and join our community of passionate readers and learners today!
        </p>

        <!-- Optional Image -->
        <div style="margin-top:30px; text-align:center;">
            <img src="<%=request.getContextPath()%>/assets/images/bookshop_interior.jpg" alt="Bookshop Interior" style="max-width:100%; border-radius:15px; box-shadow:0 6px 20px rgba(0,0,0,0.1);">
        </div>

    </section>

</main>

<%@ include file="../components/footer.jsp" %>
