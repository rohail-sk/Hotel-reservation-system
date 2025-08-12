<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hotel Reservation System</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #1e1e2f;
            color: #f0f0f0;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background-color: #2c2f3f;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.6);
            width: 360px;
            text-align: center;
            animation: fadeIn 0.8s ease-in-out;
        }

        .logo {
            width: 80px;
            height: auto;
            margin-bottom: 20px;
            border-radius: 50%;
            box-shadow: 0 4px 10px rgba(255, 255, 255, 0.1);
        }

        h2 {
            color: #ffffff;
            margin-bottom: 30px;
        }

        .menu a {
            display: block;
            text-decoration: none;
            background-color: #3d5afe;
            color: #ffffff;
            padding: 12px 20px;
            margin: 12px 0;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(61, 90, 254, 0.2);
        }

        .menu a:hover {
            background-color: #304ffe;
            transform: translateY(-2px);
        }

        .exit-button a {
            background-color: #e53935;
        }

        .exit-button a:hover {
            background-color: #c62828;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <div class="container">
        <!-- ✅ Use relative path (make sure logo is placed in your project folder e.g. /images/logo.jpg) -->
        <img src="\images\logo.jpg" alt="EasyStay" class="logo">

        <h2>Hotel Reservation System</h2>

        <div class="menu">
            <a href="reserve.jsp"> Reserve a Room</a>
            <a href="ViewReservations.jsp"> View Reservations</a>
            <a href="ActualUpdation.jsp"> Update Reservations</a>
            <a href="GetRoomNumber.jsp"> Get Room Number</a>
            <a href="DeleteReservation.jsp"> Remove a Reservation</a>
            <div class="exit-button">
                <a href="Exit.jsp"> Exit</a>
            </div>
        </div>
    </div>

</body>
</html>
