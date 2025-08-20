<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="../components/adminHeader.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Pahana Edu</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            background: #f3f4f6;
            color: #1f2937;
        }

        h1 {
            text-align: center;
            margin-top: 30px;
            color: #1e40af;
            font-size: 2.5em;
            font-weight: 700;
        }

        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            max-width: 1200px;
            margin: 40px auto;
        }

        .card {
            background: linear-gradient(135deg, #ffffff, #e0f2fe);
            padding: 25px 20px;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.08);
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            position: relative;
            overflow: hidden;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 25px rgba(0,0,0,0.15);
        }

        .card .icon {
            font-size: 3em;
            color: #2563eb;
            margin-bottom: 15px;
        }

        .card h2 {
            margin: 0;
            font-size: 1.3em;
            color: #1e3a8a;
            font-weight: 600;
        }

        .card p {
            font-size: 1.6em;
            margin-top: 10px;
            font-weight: 700;
        }

        #charts {
            background: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.08);
            max-width: 1000px;
            margin: 0 auto 50px auto;
        }

        #charts h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #1e3a8a;
            font-size: 1.8em;
        }

        @media (max-width: 900px) {
            .dashboard { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<h1>Admin Dashboard</h1>

<div class="dashboard">
    <div class="card">
        <div class="icon"><i class="fas fa-coins"></i></div>
        <h2>Total Revenue</h2>
        <p>Rs <strong>25,750</strong></p>
    </div>

    <div class="card">
        <div class="icon"><i class="fas fa-book"></i></div>
        <h2>Total Books Sold</h2>
        <p><strong>360</strong></p>
    </div>

    <div class="card">
        <div class="icon"><i class="fas fa-users"></i></div>
        <h2>Active Customers</h2>
        <p><strong>180</strong></p>
    </div>

    <div class="card">
        <div class="icon"><i class="fas fa-boxes-stacked"></i></div>
        <h2>Books in Stock</h2>
        <p><strong>520</strong></p>
    </div>
</div>

<div id="charts">
    <h2>Monthly Sales Overview</h2>
    <canvas id="salesChart" width="800" height="400"></canvas>
</div>

<script>
    const ctx = document.getElementById('salesChart').getContext('2d');
    const salesChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug"],
            datasets: [{
                label: 'Books Sold',
                data: [40, 70, 110, 90, 65, 120, 140, 100],
                backgroundColor: 'rgba(59, 130, 246, 0.6)',
                borderColor: 'rgba(59, 130, 246, 1)',
                borderWidth: 2,
                borderRadius: 6
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { position: 'top', labels: { font: { size: 14 } } },
                tooltip: { mode: 'index', intersect: false }
            },
            interaction: { mode: 'nearest', axis: 'x', intersect: false },
            scales: {
                y: { beginAtZero: true, ticks: { stepSize: 20 } },
                x: { ticks: { font: { size: 14 } } }
            }
        }
    });
</script>

</body>
</html>
