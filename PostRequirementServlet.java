package controller;
import db.DBConnection;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/PostRequirementServlet")
public class PostRequirementServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        // Agar session mein naam nahi hai, toh temporary name de do taaki error na aaye
        String ngoName = (String) session.getAttribute("userName");
        if (ngoName == null) { 
            ngoName = "Registered NGO"; 
        }

        try (Connection con = DBConnection.getConn()) {
            // Table name 'requirements' hi rakhein
            String sql = "INSERT INTO requirements (ngo_name, category, urgency, city) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            
            ps.setString(1, ngoName);
            ps.setString(2, request.getParameter("category"));
            ps.setInt(3, Integer.parseInt(request.getParameter("urgency")));
            ps.setString(4, request.getParameter("city"));

            if (ps.executeUpdate() > 0) {
                // Success hone par wapas NGO Dashboard bhejo msg ke saath
                response.sendRedirect("ngo_dashboard.jsp?msg=broadcast_done");
            } 
        } catch (Exception e) { 
            e.printStackTrace(); 
            response.sendRedirect("ngo_dashboard.jsp?msg=error");
        }
    }
}