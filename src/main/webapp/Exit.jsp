<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exit</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #1e1e2f;
            color: #f0f0f0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .card {
            background-color: #2c2f3f;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.6);
            text-align: center;
            animation: fadeIn 0.6s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        h2 {
            margin-bottom: 10px;
            font-size: 24px;
        }

        p {
            font-size: 16px;
            color: #ccc;
            margin-bottom: 25px;
        }

        .home-btn {
            background: #3d5afe;
            color: #fff;
            font-size: 15px;
            padding: 10px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
        }

        .home-btn:hover {
            background: #304ffe;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<div class="card">
    <h2>Thank You for Using Our Hotel Reservation System</h2>
    <p>We hope to serve you again soon!</p>
    <!-- <a href="home.jsp"><button class="home-btn">Back to Home</button></a> -->
</div>

</body>
</html>
