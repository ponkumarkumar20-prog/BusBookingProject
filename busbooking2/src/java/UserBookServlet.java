import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import util.DBConnection;

@WebServlet("/UserBookServlet")
public class UserBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int busId = Integer.parseInt(req.getParameter("busId"));
        int passengers = Integer.parseInt(req.getParameter("passengers"));
        String seatNumbers = req.getParameter("seatNumbers");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO bookings (user_id, bus_id, passengers, seat_numbers) VALUES (?, ?, ?, ?)"
            );

            ps.setInt(1, userId);
            ps.setInt(2, busId);
            ps.setInt(3, passengers);
            ps.setString(4, seatNumbers);

            ps.executeUpdate();

            // ✅ Redirect to User Dashboard after booking
            res.sendRedirect("userDashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
