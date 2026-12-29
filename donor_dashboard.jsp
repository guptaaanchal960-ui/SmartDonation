<%@page import="java.sql.*, db.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("userName") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String user = (String) session.getAttribute("userName");
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donor Dashboard | Smart Donation</title>
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    
    <style>
        :root { --sidebar-bg: #1e293b; --accent: #3b82f6; --bg-color: #f1f5f9; }
        body { font-family: 'Poppins', sans-serif; background-color: var(--bg-color); margin: 0; }

        /* Sidebar - ORIGINAL STYLE */
        .sidebar { width: 260px; height: 100vh; position: fixed; background: var(--sidebar-bg); color: white; z-index: 1000; overflow-y: auto; }
        .sidebar-brand { padding: 25px; font-size: 1.4rem; font-weight: bold; color: #60a5fa; border-bottom: 1px solid #334155; text-align: center; }
        .nav-link { padding: 12px 25px; color: #94a3b8; text-decoration: none; display: block; transition: 0.3s; border-left: 4px solid transparent; }
        .nav-link:hover, .nav-link.active { background: #334155; color: white; border-left: 4px solid var(--accent); }
        .nav-link i { width: 25px; }

        /* Main Content */
        .main-content { margin-left: 260px; padding: 30px; }

        /* Slider */
        .impact-slider { border-radius: 20px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin-bottom: 40px; background: #000; }
        .carousel-item { height: 420px; background: #000; text-align: center; } 
        .carousel-item img { max-height: 100%; max-width: 100%; width: auto; margin: auto; object-fit: contain; filter: brightness(0.8); }
        .carousel-caption { background: rgba(0, 0, 0, 0.7); backdrop-filter: blur(10px); border-radius: 20px; padding: 20px; bottom: 30px; border: 1px solid rgba(255,255,255,0.1); }

        .stat-card { background: white; border-radius: 15px; padding: 25px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); text-align: center; border: none; transition: 0.3s; }
        .stat-card:hover { transform: translateY(-5px); }
    </style>
</head>
<body>

    <div class="sidebar shadow">
        <div class="sidebar-brand">🌟 SmartDonation</div>
        <nav class="nav flex-column mt-3">
            <a class="nav-link active" href="donor_dashboard.jsp"><i class="fa-solid fa-gauge-high"></i> Dashboard</a>
            <a class="nav-link" href="make_donation.jsp"><i class="fa-solid fa-hand-holding-heart"></i> Make Donation</a>
            <a class="nav-link" href="my_donations.jsp"><i class="fa-solid fa-list-check"></i> My Donations</a>
            <a class="nav-link" href="pick_delivery.jsp"><i class="fa-solid fa-truck-fast"></i> Pick & Delivery</a>
            <a class="nav-link" href="my_impact.jsp"><i class="fa-solid fa-earth-americas"></i> My Impact</a>
            <a class="nav-link" href="notifications.jsp"><i class="fa-solid fa-bell"></i> Notifications</a>
            <a class="nav-link" href="certificates.jsp"><i class="fa-solid fa-award"></i> Certificates</a>
            <a class="nav-link" href="profile.jsp"><i class="fa-solid fa-user-gear"></i> My Profile</a>
            <a class="nav-link text-danger mt-4" href="logout.jsp"><i class="fa-solid fa-power-off"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <header class="d-flex justify-content-between align-items-center mb-5" data-aos="fade-down">
            <div>
                <h2 class="fw-bold">Welcome, <%= user %>! 👋</h2>
                <p class="text-muted">You are making the world a better place.</p>
            </div>
            <img src="https://ui-avatars.com/api/?name=<%= user %>&background=3b82f6&color=fff" class="rounded-circle shadow" width="55">
        </header>

        <div id="impactSlider" class="carousel slide impact-slider" data-bs-ride="carousel" data-bs-interval="3000">
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <img src="<%= contextPath %>/images/image1.jpeg" alt="Food">
                    <div class="carousel-caption">
                        <h3 class="fw-bold text-warning">Food Donation</h3>
                        <p>Feed the hungry. Your surplus can be someone's survival.</p>
                        <a href="make_donation.jsp?cat=food" class="btn btn-warning fw-bold rounded-pill px-4">Donate Food</a>
                    </div>
                </div>
                </div>
            <button class="carousel-control-prev" type="button" data-bs-target="#impactSlider" data-bs-slide="prev"><span class="carousel-control-prev-icon"></span></button>
            <button class="carousel-control-next" type="button" data-bs-target="#impactSlider" data-bs-slide="next"><span class="carousel-control-next-icon"></span></button>
        </div>

        <div class="row mt-4 mb-4" data-aos="fade-up">
            <div class="col-12">
                <div class="card shadow-sm border-0" style="border-radius: 20px; background: white; overflow: hidden;">
                    <div class="card-header bg-danger text-white p-3 border-0">
                        <h5 class="mb-0 fw-bold"><i class="fa-solid fa-bell-concierge fa-beat me-2"></i> Urgent NGO Requirements</h5>
                    </div>
                    <div class="card-body p-0">
                        <ul class="list-group list-group-flush">
                            <%
                                try (Connection con = DBConnection.getConn()) {
                                    String reqSql = "SELECT * FROM requirements ORDER BY urgency DESC LIMIT 3";
                                    Statement st = con.createStatement();
                                    ResultSet rsReq = st.executeQuery(reqSql);
                                    boolean hasReq = false;
                                    while(rsReq.next()) {
                                        hasReq = true;
                                        int urgency = rsReq.getInt("urgency");
                            %>
                            <li class="list-group-item d-flex justify-content-between align-items-center p-3 border-bottom">
                                <div>
                                    <h6 class="mb-1 fw-bold text-dark"><%= rsReq.getString("category") %> needed in <%= rsReq.getString("city") %></h6>
                                    <small class="text-muted">NGO: <b><%= rsReq.getString("ngo_name") %></b></small>
                                </div>
                                <div class="text-end">
                                    <span class="badge <%= (urgency >= 4) ? "bg-danger" : "bg-warning text-dark" %> rounded-pill mb-1">Priority: <%= urgency %></span>
                                    <br><a href="make_donation.jsp" class="btn btn-sm btn-outline-primary rounded-pill py-0 px-3">Help Now</a>
                                </div>
                            </li>
                            <% 
                                    }
                                    if(!hasReq) {
                                        out.print("<li class='list-group-item text-center p-4 text-muted'>Abhi koi urgent requirement nahi hai.</li>");
                                    }
                                } catch(Exception e) { 
                                    e.printStackTrace(); 
                                }
                            %>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-4" data-aos="fade-up">
            <div class="col-md-4"><div class="stat-card"><h3>15</h3><p class="text-muted mb-0">Total Donations</p></div></div>
            <div class="col-md-4"><div class="stat-card"><h3>120</h3><p class="text-muted mb-0">Lives Impacted</p></div></div>
            <div class="col-md-4"><div class="stat-card"><h3>Silver</h3><p class="text-muted mb-0">Donor Rank</p></div></div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://unpkg.com/aos@next/dist/aos.js"></script>
    <script>AOS.init();</script>
</body>
</html>