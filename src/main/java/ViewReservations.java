import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/viewReservations")
public class ViewReservations extends HttpServlet{
	protected void service(HttpServletRequest req, HttpServletResponse rep) {
		
		final String url = "jdbc:mysql://localhost:3306/hotel_db";
	     final String user = "root";
	    final String pass = "root";
		String select = "SELECT *FROM reservation";
		
	try {
		
		 Class.forName("com.mysql.cj.jdbc.Driver");
	        Connection con = DriverManager.getConnection(url,user,pass);
	        PreparedStatement ps = con.prepareStatement(select);
	        ResultSet rs = ps.executeQuery(select);
            //HttpSession session = req.getSession();
            List<ViewReservations_List> reservations_list = new ArrayList<>();

            while(rs.next()){
            int reservationId = rs.getInt("reservation_id");
            String name = rs.getString("guest_name");
            int roomNo = rs.getInt("room_no");
            String contact = rs.getString("contact_no");
            String reservedDate = rs.getString("reservation_date");
            
//            session.setAttribute("session_reservationId", reservationId);
//            session.setAttribute("session_name", name);
//            session.setAttribute("session_roomNo", roomNo);
//            session.setAttribute("session_contact", contact);
//            session.setAttribute("session_reservedDate", reservedDate);
            ViewReservations_List obj = new ViewReservations_List(reservationId,name,roomNo,contact,reservedDate);
            reservations_list.add(obj);
	}
            req.setAttribute("reservations_list", reservations_list);
            
            RequestDispatcher rd = req.getRequestDispatcher("/ViewReservations.jsp");
            rd.include(req, rep);
}
	catch(SQLException  | ClassNotFoundException | ServletException | IOException e) {
		
		System.out.println(e.getMessage());
	}
	}
}
