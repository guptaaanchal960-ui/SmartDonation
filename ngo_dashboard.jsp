<%@page import="java.sql.*, db.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("userName") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>NGO Dashboard - Smart Donation</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f4f7f6; }
        .navbar { background: #27ae60 !important; }
        .form-section { background: white; padding: 30px; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); height: 100%; }
        .donation-card { background: white; border-radius: 15px; border-left: 5px solid #27ae60; transition: 0.3s; }
        .donation-card:hover { transform: scale(1.02); }
        .urgency-badge { font-size: 0.8rem; padding: 4px 12px; border-radius: 50px; background: #fff3cd; color: #856404; border: 1px solid #ffeeba; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark shadow">
        <div class="container">
            <a class="navbar-brand" href="#"><i class="fa-solid fa-building-ngo me-2"></i> NGO Portal</a>
            <div class="ms-auto">
                <span class="text-white me-3">Welcome, <b><%= session.getAttribute("userName") %></b></span>
                <a href="logoutpage.jsp" class="btn btn-outline-light btn-sm rounded-pill">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row">
            <div class="col-lg-5 mb-4">
                <div class="form-section" data-aos="fade-right">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4 class="mb-0">Post Requirement</h4>
                        <span class="urgency-badge">AI Priority</span>
                    </div>
                    
                    <form action="PostRequirementServlet" method="post">
                        <div class="mb-3">
                            <label class="form-label">City Location</label>
                            <input type="text" name="city" class="form-control" placeholder="e.g. Mumbai" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Category</label>
                            <select name="category" class="form-select">
                                <option value="Food">Food Items</option>
                                <option value="Clothes">Clothes</option>
                                <option value="Books">Books</option>
                                <option value="Medicine">Medicine</option>
                            </select>
                        </div>
                        <div class="mb-4">
                            <label class="form-label">Urgency (1 Low - 5 High)</label>
                            <input type="range" name="urgency" class="form-range" min="1" max="5" step="1" oninput="this.nextElementSibling.value = this.value">
                            <output class="fw-bold text-success">3</output>
                        </div>
                        <% 
    String m = request.getParameter("msg");
    if("broadcast_done".equals(m)) {
%>
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <strong>🚀 Success!</strong> Aapki urgency donors tak pahunch gayi hai.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
<% } %>
                        <button type="submit" class="btn btn-success w-100 py-2 fw-bold">Broadcast to AI Engine</button>
                    </form>
                </div>
            </div>

            <div class="col-lg-7">
                <div class="d-flex justify-content-between align-items-center mb-4" data-aos="fade-left">
                    <h4 class="fw-bold"><i class="fa-solid fa-hand-holding-heart text-success me-2"></i> Available Donations</h4>
                </div>

                <div class="row overflow-auto" style="max-height: 500px;" data-aos="fade-up">
                    <%
                        try (Connection con = DBConnection.getConn()) {
                            // Wahi donations dikhao jo pending hain
                            String sql = "SELECT * FROM donations WHERE status = 'Pending' OR status = 'Awaiting Pickup' ORDER BY id DESC";
                            Statement st = con.createStatement();
                            ResultSet rs = st.executeQuery(sql);
                            
                            boolean found = false;
                            while(rs.next()) {
                                found = true;
                    %>
                    <div class="col-12 mb-3">
                        <div class="card donation-card shadow-sm p-3">
                            <div class="d-flex justify-content-between">
                                <h5 class="text-success fw-bold"><%= rs.getString("category") %></h5>
                                <small class="text-muted"><%= rs.getString("pickup_date") %></small>
                            </div>
                            <p class="mb-1 text-secondary"><b>Donor:</b> <%= rs.getString("donor_name") %></p>
                            <p class="mb-2">📍 <%= rs.getString("address") %></p>
                            
                            <form action="UpdateStatusServlet" method="post">
                                <input type="hidden" name="donationId" value="<%= rs.getInt("id") %>">
                                <button type="submit" class="btn btn-outline-success btn-sm px-4 rounded-pill">Collect Donation</button>
                            </form>
                        </div>
                    </div>
                    <%
                            }
                            if(!found) {
                                out.print("<div class='text-center p-5 bg-white rounded shadow-sm'><p class='text-muted'>No active donations in your area.</p></div>");
                            }
                        } catch(Exception e) { out.print("Error: " + e.getMessage()); }
                    %>
                </div>
            </div>
        </div>
    </div>

    <script src="https://unpkg.com/aos@next/dist/aos.js"></script>
    <script>AOS.init();</script>
</body>
</html>