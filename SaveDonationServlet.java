package controller;
import db.DBConnection;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/SaveDonationServlet")
public class SaveDonationServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String donorName = (String) session.getAttribute("userName");
        try (Connection con = DBConnection.getConn()) {
            String query = "INSERT INTO donations(donor_name, category, title, description, address, pickup_date, pickup_time, phone, status) VALUES(?,?,?,?,?,?,?,?,?)";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, donorName);
            pst.setString(2, request.getParameter("category"));
            pst.setString(3, request.getParameter("title"));
            pst.setString(4, request.getParameter("description"));
            pst.setString(5, request.getParameter("address"));
            pst.setString(6, request.getParameter("pickup_date"));
            pst.setString(7, request.getParameter("pickup_time"));
            pst.setString(8, request.getParameter("phone"));
            pst.setString(9, "Awaiting Pickup");
            if (pst.executeUpdate() > 0) response.sendRedirect("donation_success.jsp");
        } catch (Exception e) { e.printStackTrace(); }
    }
}