import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.io.IOException;
import java.sql.Connection;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/updateReservations")
public class updateReservations extends HttpServlet{
	protected void service(HttpServletRequest req, HttpServletResponse rep) {
		int res_id = Integer.parseInt(req.getParameter("reservationid1"));
		
		
		//System.out.println(res_id);
		  final String url = "jdbc:mysql://localhost:3306/hotel_db";
		    final String user = "root";
		  final String pass = "root";
		
		try {
            Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection(url,user,pass);
            String sql = "SELECT reservation_id FROM reservation WHERE reservation_id =? ";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, res_id);
			
			if(reservationExists(con,res_id,ps)) {
				RequestDispatcher rd = req.getRequestDispatcher("/ActualUpdation.jsp");
				req.setAttribute("res_id",res_id);
				req.getRequestDispatcher("/ActualUpdation.jsp");
				rd.include(req, rep);
			}else {
				RequestDispatcher rd = req.getRequestDispatcher("/invalidId.jsp");
				rd.include(req, rep);
			}
		}catch(SQLException | ClassNotFoundException | ServletException | IOException e) {
			System.out.println(e.getMessage());
		}
	}
	
	private static boolean reservationExists(Connection con, int reservationId,PreparedStatement ps){
        try{
            String sql = "SELECT reservation_id FROM reservation WHERE reservation_id = "+reservationId+" ";
            ResultSet rs = ps.executeQuery(sql);
            return rs.next();
        }catch(SQLException e){
            System.out.println(e.getMessage());
            return false;
        }
}
}
