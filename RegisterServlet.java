package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");
        String role = request.getParameter("role");

        // Null check taaki empty data submit na ho
        if (name == null || email == null || role == null) {
            response.sendRedirect("signup.jsp?error=invalid");
            return;
        }

        try (Connection con = DBConnection.getConn()) {
            // Hum 'donor' table use kar rahe hain (Check karein aapka table name 'users' hai ya 'donor')
            String sql = "INSERT INTO donor (name, email, password, role) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, pass);
            ps.setString(4, role);

            if (ps.executeUpdate() > 0) {
                HttpSession session = request.getSession();
                session.setAttribute("userName", name);
                session.setAttribute("userRole", role); // Dashboard security ke liye zaroori hai

                // Role wise redirection
                if (role.equalsIgnoreCase("donor")) {
                    response.sendRedirect("donor_dashboard.jsp");
                } else if (role.equalsIgnoreCase("ngo")) {
                    response.sendRedirect("ngo_dashboard.jsp");
                } else {
                    response.sendRedirect("login.jsp?msg=success");
                }
            } else {
                // Agar executeUpdate 0 return kare
                response.sendRedirect("signup.jsp?error=failed");
            }

        } catch (SQLIntegrityConstraintViolationException e) {
            // Agar email already exist karti ho
            response.sendRedirect("signup.jsp?error=exists");
        } catch (Exception e) {
            e.printStackTrace();
            // Generic error handle karne ke liye taaki blank page na aaye
            response.sendRedirect("signup.jsp?error=server");
        }
    }
}