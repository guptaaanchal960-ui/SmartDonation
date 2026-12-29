package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        try (Connection con = DBConnection.getConn()) {
            // Email aur password se user dhoondna
            String sql = "SELECT * FROM donor WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, pass);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                
                // 1. User ka naam save karein
                session.setAttribute("userName", rs.getString("name"));
                
                // 2. Role nikaalein aur session mein save karein (IMPORTANT)
                String role = rs.getString("role").trim();
                session.setAttribute("userRole", role); 

                // 3. Role ke basis par sahi dashboard par bhejein
                if (role.equalsIgnoreCase("donor")) {
                    response.sendRedirect("donor_dashboard.jsp");
                } else if (role.equalsIgnoreCase("ngo")) {
                    response.sendRedirect("ngo_dashboard.jsp");
                } else {
                    response.sendRedirect("login.jsp?error=role");
                }
            } else {
                // Invalid credentials
                response.sendRedirect("login.jsp?error=invalid");
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Server error handle karein
            response.sendRedirect("login.jsp?error=server");
        }
    }
}