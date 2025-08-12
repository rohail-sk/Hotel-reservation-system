<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Get Room Number</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #1e1e2f;
            color: #f0f0f0;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .wrapper {
            background: #2c2f3f;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.6);
            width: 380px;
            animation: fadeIn 0.8s ease-in-out;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin: 12px 0 6px;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #555;
            background: #1e1e2f;
            color: #f0f0f0;
        }

        input[type="submit"] {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            background: #3d5afe;
            color: #fff;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
        }

        input[type="submit"]:hover {
            background: #304ffe;
            transform: translateY(-2px);
        }

        .result-msg {
            margin-top: 20px;
            text-align: center;
            font-size: 16px;
            color: #4caf50;
        }

        .error-msg {
            margin-top: 20px;
            text-align: center;
            font-size: 16px;
            color: #ff6b6b;
        }

        .back-btn {
            margin-top: 25px;
            text-align: center;
        }

        .back-btn button {
            background: #3d5afe;
            color: #fff;
            font-size: 15px;
            padding: 10px 22px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
        }

        .back-btn button:hover {
            background: #304ffe;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<div class="wrapper">
    <h2>Get Associated Room Number</h2>

    <form method="post">
        <label for="reservationId1">Reservation ID</label>
        <input type="text" id="reservationId1" name="reservationId1" required>

        <input type="submit" value="Submit" />
    </form>

<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String resId = request.getParameter("reservationId1");
        final String url = "jdbc:mysql://localhost:3306/hotel_db";
        final String user = "root";
        final String pass = "root";
        String SelectQuery = "SELECT room_no FROM reservation WHERE reservation_id = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(SelectQuery);
            ps.setInt(1, Integer.parseInt(resId));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
%>              <div class="result-msg">The room number associated with the given ID is <strong><%= rs.getInt("room_no") %></strong>.</div> <%
            } else {
%>              <div class="error-msg">The given reservation ID doesn't exist.</div> <%
            }

            rs.close(); ps.close(); con.close();
        } catch (Exception e) {
%>          <div class="error-msg">Error: <%= e.getMessage() %></div> <%
        }
    }
%>

    <div class="back-btn">
        <a href="home.jsp"><button>Back</button></a>
    </div>
</div>

</body>
</html>
