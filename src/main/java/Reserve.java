import java.io.IOException;
import java.sql.*;

import java.util.Scanner;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/reserve")
public class Reserve extends HttpServlet{
protected void service(HttpServletRequest req, HttpServletResponse rep) {
		
	String name = req.getParameter("name1");
	String contact = req.getParameter("contact1");
	int roomNo = Integer.parseInt(req.getParameter("room1"));
	
	//System.out.println(name+" "+contact+" "+roomNo);
	final String url = "jdbc:mysql://localhost:3306/hotel_db";
     final String user = "root";
    final String pass = "root";
    
    try{
    	
	        Class.forName("com.mysql.cj.jdbc.Driver");
	        Connection con = DriverManager.getConnection(url,user,pass);
        String insert = "INSERT INTO reservation(guest_name,room_no,contact_no) VALUES (?,?,?)";
        PreparedStatement ps = con.prepareStatement(insert);
        ps.setString(1, name);
        ps.setInt(2, roomNo);
        ps.setString(3, contact);
        
        int rowsAffected = ps.executeUpdate();
        if(rowsAffected > 0){
            HttpSession session = req.getSession();
            session.setAttribute("session_name",name);
            RequestDispatcher rd = req.getRequestDispatcher("/WelcomeReserve.jsp");
            rd.include(req, rep);
        }else{
        	RequestDispatcher rd = req.getRequestDispatcher("/FailedReservation.jsp");
            rd.include(req, rep);
        }
    }
    catch(ClassNotFoundException | SQLException | ServletException | IOException e){
    	
        System.out.println(e.getMessage());
    }
	}
}
