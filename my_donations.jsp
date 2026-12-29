<%@page import="java.sql.*, db.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>My Donation Records</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .container { margin-top: 50px; }
        .table-container { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .status-pending { background-color: #ffc107; color: #000; } /* Yellow for Pending */
        .status-collected { background-color: #198754; color: #fff; } /* Green for Collected */
    </style>
</head>
<body>

<div class="container">
    <div class="table-container">
        <h2 class="text-center mb-4 text-primary">My Donation History</h2>
        
        <table class="table table-hover table-bordered">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Category</th>
                    <th>Description</th>
                    <th>Address</th>
                    <th>Pickup Date & Time</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    try {
                        Connection con = DBConnection.getConn();
                        String dName = (String) session.getAttribute("userName");

                        if (dName == null) {
                            out.println("<tr><td colspan='6' class='text-center text-danger'>No active session. Please login again.</td></tr>");
                        } else {
                            String sql = "SELECT id, category, description, address, pickup_date, pickup_time, status FROM donations WHERE donor_name = ? ORDER BY id DESC";
                            PreparedStatement ps = con.prepareStatement(sql);
                            ps.setString(1, dName);
                            ResultSet rs = ps.executeQuery();

                            boolean found = false;
                            while (rs.next()) {
                                found = true;
                                String currentStatus = rs.getString("status");
                %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("category") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td><%= rs.getString("address") %></td>
                    <td><%= rs.getString("pickup_date") %> (<%= rs.getString("pickup_time") %>)</td>
                    <td>
                        <%-- Smart Status Badge Logic --%>
                        <% if(currentStatus != null && currentStatus.equalsIgnoreCase("Collected")) { %>
                            <span class="badge status-collected"><i class="bi bi-check-circle"></i> Collected by NGO ✅</span>
                        <% } else if(currentStatus != null && (currentStatus.equalsIgnoreCase("Pending") || currentStatus.equalsIgnoreCase("Awaiting Pickup"))) { %>
                            <span class="badge status-pending">Awaiting Pickup ⏳</span>
                        <% } else { %>
                            <span class="badge bg-info text-dark"><%= currentStatus %></span>
                        <% } %>
                    </td>
                </tr>
                <%
                            }
                            if (!found) {
                                out.println("<tr><td colspan='6' class='text-center text-muted'>You haven't made any donations yet.</td></tr>");
                            }
                        }
                    } catch (Exception e) {
                        out.println("<tr><td colspan='6' class='text-danger text-center'>Error loading data.</td></tr>");
                        e.printStackTrace();
                    }
                %>
            </tbody>
        </table>
        
        <div class="mt-3 text-center">
            <a href="donor_dashboard.jsp" class="btn btn-secondary px-4">Back to Dashboard</a>
        </div>
    </div>
</div>

</body>
</html>