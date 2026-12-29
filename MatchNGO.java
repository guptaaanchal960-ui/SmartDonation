package controller;
import db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/MatchNGO")
public class MatchNGO extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String selectedItem = request.getParameter("item");
        List<Map<String, String>> ngoList = new ArrayList<>();
        try (Connection con = DBConnection.getConn()) {
            String sql = "SELECT u.name, r.item_category, r.urgency_level, r.city FROM users u JOIN ngo_requirements r ON u.id = r.ngo_id WHERE r.item_category = ? ORDER BY r.urgency_level DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, selectedItem);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, String> ngo = new HashMap<>();
                ngo.put("name", rs.getString("name"));
                ngo.put("urgency", rs.getString("urgency_level"));
                ngo.put("city", rs.getString("city"));
                ngoList.add(ngo);
            }
            request.setAttribute("recommendedNGOs", ngoList);
            request.setAttribute("searchedItem", selectedItem);
            request.getRequestDispatcher("recommendation_result.jsp").forward(request, response);
        } catch (Exception e) { e.printStackTrace(); }
    }
}