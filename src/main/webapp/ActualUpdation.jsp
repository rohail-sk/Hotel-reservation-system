<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" isELIgnored="false"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Reservation</title>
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
            box-shadow: 0 8px 20px rgba(0,0,0,.6);
            width: 380px;
            animation: fadeIn 0.8s ease-in-out;
        }

        h2 {
            margin-top: 0;
            text-align: center;
        }

        label {
            display: block;
            margin: 12px 0 6px;
            font-weight: 500;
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
            margin-top: 22px;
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
    </style>
</head>
<body>

<div class="wrapper">
    <h2>Update Reservation</h2>

    <form method="post" action="ActualUpdation.jsp">
        <label for="resId1">Reservation ID</label>
        <input type="text" id="resId1" name="resId1" required>

        <label for="name1">Name</label>
        <input type="text" id="name1" name="name1" required>

        <label for="room1">Room No.</label>
        <input type="text" id="room1" name="room1" required>

        <label for="contact1">Contact No.</label>
        <input type="text" id="contact1" name="contact1" required>

        <input type="hidden" name="res_id" value="123">

        <input type="submit" value="Update">
    </form>

    <div class="back-btn">
        <a href="home.jsp"><button>Back</button></a>
    </div>

<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String roomStr = request.getParameter("room1");
        String name = request.getParameter("name1");
        String contact = request.getParameter("contact1");
        String idstr = request.getParameter("resId1");

        final String url = "jdbc:mysql://localhost:3306/hotel_db";
        final String user = "root";
        final String pass = "root";
        String updateQuery = "UPDATE reservation SET guest_name = ?, room_no = ?, contact_no = ? WHERE reservation_id = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(updateQuery);
            ps.setString(1, name);
            ps.setInt(2, Integer.parseInt(roomStr));
            ps.setString(3, contact);
            ps.setInt(4, Integer.parseInt(idstr));

            int rowsAffected = ps.executeUpdate();
            ps.close();
            con.close();

            if (rowsAffected > 0) {
%>          <div class="msg-success">Reservation updated successfully.</div> <%
            } else {
%>          <div class="msg-error">Invalid Reservation ID.</div> <%
            }
        } catch (Exception e) {
%>      <div class="msg-error">Error: <%= e.getMessage() %></div> <%
        }
    }
%>
</div>

</body>
</html>
