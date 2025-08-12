<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Reservation</title>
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
            width: 400px;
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
            background: #e53935;
            color: #fff;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
        }

        input[type="submit"]:hover {
            background: #d32f2f;
            transform: translateY(-2px);
        }

        .msg-success {
            color: #4caf50;
            text-align: center;
            margin-top: 20px;
        }

        .msg-error {
            color: #ff6b6b;
            text-align: center;
            margin-top: 20px;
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
    <h2>Delete Reservation</h2>

    <form method="post" action="DeleteReservation.jsp">
        <label for="reservationId1">Reservation ID</label>
        <input type="text" id="reservationId1" name="reservationId1" required>

        <input type="submit" value="Submit">
    </form>

<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String resId = request.getParameter("reservationId1");
        final String url = "jdbc:mysql://localhost:3306/hotel_db";
        final String user = "root";
        final String pass = "root";
        String DeleteQuery = "DELETE FROM reservation WHERE reservation_id = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(DeleteQuery);

            int res_id = Integer.parseInt(resId);
            ps.setInt(1, res_id);

            int rowsAffected = ps.executeUpdate();
            ps.close(); con.close();

            if (rowsAffected > 0) {
%>              <div class="msg-success">Reservation deleted successfully.</div> <%
            } else {
%>              <div class="msg-error">The given reservation ID doesn't exist.</div> <%
            }

        } catch (SQLException | ClassNotFoundException e) {
%>          <div class="msg-error">Error: <%= e.getMessage() %></div> <%
        }
    }
%>

    <div class="back-btn">
        <a href="home.jsp"><button>Back</button></a>
    </div>
</div>

</body>
</html>
