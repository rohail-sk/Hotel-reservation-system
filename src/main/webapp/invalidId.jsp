<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reservation Error</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #1e1e2f;
            color: #f0f0f0;
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            background-color: #2c2f3f;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.6);
            text-align: center;
            animation: fadeIn 0.8s ease-in-out;
            max-width: 420px;
        }

        .error-icon {
            font-size: 40px;
            color: #ff5252;
            margin-bottom: 15px;
        }

        h2 {
            font-size: 22px;
            margin-bottom: 10px;
            color: #ff6b6b;
        }

        .subtitle {
            font-size: 15px;
            color: #cccccc;
            margin-bottom: 25px;
        }

        a button {
            background-color: #3d5afe;
            color: white;
            font-size: 16px;
            padding: 10px 22px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        a button:hover {
            background-color: #304ffe;
            transform: translateY(-2px);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="error-icon">❗</div>
        <h2>The Reservation ID doesn't exist</h2>
        <div class="subtitle">Please check the ID and try again.</div>
        <a href="home.jsp"><button>Back to Home</button></a>
    </div>

</body>
</html>
