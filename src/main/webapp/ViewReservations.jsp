<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" isELIgnored="false"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Reservations</title>
    <style>
        /* ----------  GLOBAL DARK THEME  ---------- */
        body{
            font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;
            background:#1e1e2f;
            color:#f0f0f0;
            margin:0;
            display:flex;
            justify-content:center;
            align-items:flex-start;
            min-height:100vh;
        }
        @keyframes fadeIn{from{opacity:0;transform:translateY(-10px);}to{opacity:1;transform:translateY(0);}}

        /* ----------  CARD / WRAPPER  ---------- */
        .wrapper{
            background:#2c2f3f;
            padding:40px 30px;
            margin-top:40px;
            border-radius:15px;
            box-shadow:0 8px 20px rgba(0,0,0,.6);
            width:90%;
            max-width:1100px;
            animation:fadeIn .8s ease-in-out;
        }
        h2{margin:0 0 25px;text-align:center;}

        /* ----------  TABLE  ---------- */
        table{
            width:100%;
            border-collapse:collapse;
        }
        th,td{
            padding:12px 15px;
            text-align:center;
        }
        th{
            background:#3d5afe;
        }
        tr:nth-child(even){background:#24273a;}
        tr:nth-child(odd){background:#1e1e2f;}

        /* ----------  BUTTON  ---------- */
        .back-btn{
            margin-top:25px;
            text-align:center;
        }
        .back-btn button{
            background:#3d5afe;
            color:#fff;
            font-size:16px;
            padding:10px 24px;
            border:none;
            border-radius:8px;
            cursor:pointer;
            transition:background .3s,transform .2s;
        }
        .back-btn button:hover{
            background:#304ffe;
            transform:translateY(-2px);
        }
    </style>
</head>
<body>

<div class="wrapper">
    <h2>Available Reservations</h2>

    <table>
        <tr>
            <th>Reservation&nbsp;ID</th>
            <th>Name</th>
            <th>Room&nbsp;Number</th>
            <th>Contact&nbsp;Number</th>
            <th>Reservation&nbsp;Date</th>
        </tr>

        <%
            final String url  = "jdbc:mysql://localhost:3306/hotel_db";
            final String user = "root";
            final String pass = "root";
            String select = "SELECT * FROM reservation";

            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(url,user,pass);
                PreparedStatement ps = con.prepareStatement(select);
                ResultSet rs = ps.executeQuery();

                if(!rs.isBeforeFirst()){   // no rows
        %>
                    <tr><td colspan="5">No reservations found.</td></tr>
        <%
                }else{
                    while(rs.next()){
        %>
                        <tr>
                            <td><%= rs.getInt("reservation_id") %></td>
                            <td><%= rs.getString("guest_name") %></td>
                            <td><%= rs.getInt("room_no") %></td>
                            <td><%= rs.getString("contact_no") %></td>
                            <td><%= rs.getString("reservation_date") %></td>
                        </tr>
        <%
                    }
                }
                rs.close(); ps.close(); con.close();
            }catch(SQLException | ClassNotFoundException e){
                out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>

    <div class="back-btn">
        <a href="home.jsp"><button>Back</button></a>
    </div>
</div>

</body>
</html>
