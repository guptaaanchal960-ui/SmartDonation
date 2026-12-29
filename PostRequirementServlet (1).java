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
        String ngoName = (String) request.getSession().getAttribute("userName");
        String city = request.getParameter("city");
        String category = request.getParameter("category");
        int urgency = Integer.parseInt(request.getParameter("urgency"));

        try (Connection con = DBConnection.getConn()) {
            String sql = "INSERT INTO requirements (ngo_name, city, category, urgency) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, ngoName);
            ps.setString(2, city);
            ps.setString(3, category);
            ps.setInt(4, urgency);

            ps.executeUpdate();
            response.sendRedirect("ngo_dashboard.jsp?posted=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ngo_dashboard.jsp?error=1");
        }
    }
}