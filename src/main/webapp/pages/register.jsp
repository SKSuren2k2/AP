<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bookshop Register</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Poppins', sans-serif;
        height: 100vh;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        background-color: #f5f5f5;
    }

    .welcome-note {
        text-align: center;
        margin-bottom: 20px;
    }

    .welcome-note h2 {
        font-size: 2em;
        margin: 0;
        color: #444;
    }

    .welcome-note p {
        font-size: 14px;
        margin: 5px 0 0 0;
        color: #666;
    }

    .container {
        display: flex;
        width: 850px;
        max-width: 95%;
        background: rgba(255, 255, 255, 0.9);
        border-radius: 20px;
        overflow: hidden;
        box-shadow: 0 10px 40px rgba(0,0,0,0.2);
    }

    .form-side {
        flex: 1;
        padding: 40px 30px;
        display: flex;
        flex-direction: column;
        justify-content: center;
        color: #333;
    }

    .message {
        padding: 10px 15px;
        margin-bottom: 15px;
        border-radius: 6px;
        font-size: 14px;
    }

    .message.success {
        background-color: #d4edda;
        color: #155724;
        border: 1px solid #c3e6cb;
    }

    .message.error {
        background-color: #f8d7da;
        color: #721c24;
        border: 1px solid #f5c6cb;
    }

    .input-box {
        position: relative;
        margin-bottom: 20px;
    }

    .input-box input {
        width: 100%;
        padding: 12px 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        outline: none;
        font-size: 14px;
        transition: 0.3s;
    }

    .input-box input:focus {
        border-color: #0072ff;
    }

    .input-box label {
        position: absolute;
        top: 12px;
        left: 12px;
        font-size: 13px;
        color: #999;
        pointer-events: none;
        transition: 0.3s;
    }

    .input-box input:focus ~ label,
    .input-box input:not(:placeholder-shown) ~ label {
        top: -10px;
        left: 10px;
        font-size: 12px;
        color: #0072ff;
        background: #fff;
        padding: 0 4px;
    }

    .btn {
        width: 100%;
        padding: 12px;
        border: none;
        background-color: #0072ff;
        color: #fff;
        font-size: 16px;
        font-weight: 600;
        border-radius: 25px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        background-color: #005bb5;
    }

    .login-link {
        margin-top: 15px;
        font-size: 13px;
        color: #555;
        text-align: center;
    }

    .login-link a {
        color: #0072ff;
        text-decoration: none;
    }

    .login-link a:hover {
        text-decoration: underline;
    }

    .image-side {
        flex: 1;
        display: flex;
        justify-content: center;
        align-items: center;
        background-color: #f0f0f0;
    }

    .image-side img {
        max-width: 80%;
        max-height: 400px;
        object-fit: contain;
        border-radius: 10px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.2);
    }

    @media (max-width: 900px) {
        .container {
            flex-direction: column;
            align-items: center;
        }
        .image-side {
            margin-top: 20px;
        }
        .image-side img {
            max-height: 300px;
        }
    }
</style>
</head>
<body>

<!-- Welcome Note Above Container -->
<div class="welcome-note">
    <h2>Welcome to Pahana Bookshop</h2>
    <p>Create your account to start shopping for your favorite books!</p>
</div>

<div class="container">
    <div class="form-side">
        <!-- Display Registration Message -->
        <%
            String msg = (String) request.getAttribute("message");
            if (msg != null && !msg.isEmpty()) {
                String cssClass = msg.contains("successful") ? "success" : "error";
        %>
            <div class="message <%= cssClass %>"><%= msg %></div>
        <% } %>

       <form action="<%=request.getContextPath()%>/register" method="post">
            <div class="input-box">
                <input type="text" name="username" placeholder=" " required>
                <label>Username</label>
            </div>
            <div class="input-box">
                <input type="password" name="password" placeholder=" " required>
                <label>Password</label>
            </div>
            <div class="input-box">
                <input type="text" name="name" placeholder=" " required>
                <label>Full Name</label>
            </div>
            <div class="input-box">
                <input type="email" name="email" placeholder=" ">
                <label>Email</label>
            </div>
            <div class="input-box">
                <input type="text" name="contactNo" placeholder=" ">
                <label>Contact Number</label>
            </div>
            <div class="input-box">
                <input type="text" name="address" placeholder=" ">
                <label>Address</label>
            </div>
            <button type="submit" class="btn">Register</button>
            <div class="login-link">
                <p>Already have an account? <a href="/sevlet-jsp/pages/login.jsp">Login</a></p>
            </div>
        </form>
    </div>

    <div class="image-side">
        <img src="/sevlet-jsp/assets/images/Book3.jpeg" alt="Book">
    </div>
</div>

</body>
</html>
