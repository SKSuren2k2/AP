<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>PE Bookshop - Landing</title>
    <style>
        /* ===== Reset ===== */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #1e293b;
            background-color: #f8fafc;
            line-height: 1.6;
        }

        /* ===== Hero Section (Single Image) ===== */
        .hero-modern {
            display: flex;
            align-items: center;
            justify-content: space-between;
            min-height: 100vh;
            padding: 0 8%;
            background: linear-gradient(135deg, #0f172a, #1e293b);
            color: #fff;
        }

        .hero-left {
            flex: 1;
            max-width: 550px;
        }

        .hero-left h1 {
            font-size: 3.2rem;
            margin-bottom: 20px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .hero-left p {
            font-size: 1.3rem;
            margin-bottom: 30px;
            font-style: italic;
            opacity: 0.9;
        }

        .hero-right {
            flex: 1;
            display: flex;
            justify-content: center;
        }

        .hero-right img {
            width: 450px;
            max-width: 100%;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
        }

        /* ===== Modern Button ===== */
        .btn-modern {
            display: inline-block;
            padding: 14px 36px;
            font-size: 1.1rem;
            font-weight: 600;
            color: #fff;
            background: linear-gradient(135deg, #38bdf8, #0ea5e9);
            border-radius: 12px;
            text-decoration: none;
            box-shadow: 0 6px 15px rgba(0,0,0,0.25);
            transition: all 0.3s ease;
        }

        .btn-modern:hover {
            background: linear-gradient(135deg, #0ea5e9, #0369a1);
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.35);
        }

        /* ===== Showcase Section (Text Only) ===== */
        .showcase-modern.single-text {
            display: flex;
            justify-content: center;
            padding: 80px 10%;
        }

        .showcase-text {
            max-width: 600px;
            text-align: center;
        }

        .showcase-text h2 {
            font-size: 2rem;
            margin-bottom: 20px;
            color: #0f172a;
        }

        .showcase-text p {
            font-size: 1.05rem;
            color: #475569;
        }

        /* ===== Quote Banner ===== */
        .quote-banner {
            background: linear-gradient(135deg, #1e293b, #334155);
            color: #f8fafc;
            text-align: center;
            padding: 60px 20px;
            margin-top: 50px;
        }

        .quote-banner h2 {
            font-size: 1.9rem;
            font-weight: 500;
            font-style: italic;
        }
    </style>
</head>
<body>

<main class="landing-container">

    <!-- Hero Section (Single Image) -->
    <section class="hero-modern">
        <div class="hero-left">
            <h1>PE Bookshop</h1>
            <p>“A room without books is like a body without a soul.”</p>
            <a href="/sevlet-jsp/pages/login.jsp" class="btn-modern">Enter Portal</a>
        </div>
        <div class="hero-right">
            <img src="/sevlet-jsp/assets/images/landing.jpeg" alt="Books">
        </div>
    </section>

    <!-- Showcase Section (Text Only) -->
    <section class="showcase-modern single-text">
        <div class="showcase-text">
            <h2>Discover Endless Stories</h2>
            <p>Every page holds a new adventure waiting for you.
               Step into the world of imagination and knowledge.</p>
        </div>
    </section>

    <!-- Quote Banner -->
    <section class="quote-banner">
        <h2>“Once you learn to read, you will be forever free.”</h2>
    </section>

</main>

</body>
</html>
