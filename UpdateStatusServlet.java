package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateStatusServlet")
public class UpdateStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String donationId = request.getParameter("donationId");
        
        try (Connection con = DBConnection.getConn()) {
            // SQL Query status ko update karne ke liye
            String sql = "UPDATE donations SET status = 'Collected' WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(donationId));
            
            int row = ps.executeUpdate();
            if(row > 0) {
                // Success! Wapas NGO dashboard pe bhej do
                response.sendRedirect("ngo_dashboard.jsp?msg=success");
            } else {
                response.sendRedirect("ngo_dashboard.jsp?msg=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ngo_dashboard.jsp?msg=exception");
        }
    }
}