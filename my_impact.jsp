<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("userName") == null) {
        response.sendRedirect("login.jsp");
    }
    String user = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Impact | Smart Donation</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1e293b; --bg: #f8fafc; --primary: #3b82f6; }
        body { font-family: 'Poppins', sans-serif; background: var(--bg); }
        .sidebar { width: 260px; height: 100vh; position: fixed; background: var(--sidebar-bg); color: white; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        /* Impact Cards */
        .impact-card { background: white; border-radius: 20px; padding: 25px; border: none; transition: 0.3s; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        .impact-card:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
        .icon-box { width: 60px; height: 60px; border-radius: 15px; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; margin-bottom: 15px; }
        
        /* Simple CSS Chart */
        .chart-container { background: white; border-radius: 20px; padding: 30px; margin-top: 30px; }
        .bar-group { display: flex; align-items: flex-end; height: 200px; gap: 20px; justify-content: space-around; padding-top: 20px; }
        .bar { width: 40px; background: var(--primary); border-radius: 8px 8px 0 0; position: relative; transition: 0.5s; }
        .bar::before { content: attr(data-value); position: absolute; top: -25px; left: 50%; transform: translateX(-50%); font-size: 0.8rem; font-weight: bold; }
        .bar-label { text-align: center; margin-top: 10px; font-size: 0.8rem; color: #64748b; }
    </style>
</head>
<body>

    <div class="sidebar shadow">
        <div class="p-4 text-center fw-bold border-bottom border-secondary" style="color: #60a5fa; font-size: 1.4rem;">🌟 SmartDonation</div>
        <nav class="nav flex-column mt-3 px-3">
            <a class="nav-link text-white-50 p-3 mb-2" href="donor_dashboard.jsp"><i class="fa-solid fa-gauge-high me-2"></i> Dashboard</a>
            <a class="nav-link text-white-50 p-3 mb-2" href="make_donation.jsp"><i class="fa-solid fa-hand-holding-heart me-2"></i> Make Donation</a>
            <a class="nav-link p-3 mb-2 active bg-primary bg-opacity-25 text-white rounded-3" href="#"><i class="fa-solid fa-earth-americas me-2"></i> My Impact</a>
            <a class="nav-link text-white-50 p-3 mb-2" href="my_donations.jsp"><i class="fa-solid fa-list-check me-2"></i> My Donations</a>
            <a class="nav-link text-white-50 p-3 mb-2 text-danger mt-5" href="logoutpage.jsp"><i class="fa-solid fa-power-off me-2"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 class="fw-bold mb-2">Social Impact Score 🌍</h2>
        <p class="text-muted mb-4">See how your contributions are making a difference.</p>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="impact-card">
                    <div class="icon-box bg-primary bg-opacity-10 text-primary"><i class="fa-solid fa-users"></i></div>
                    <h3 class="fw-bold">45</h3>
                    <p class="text-muted mb-0">Lives Impacted</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="impact-card">
                    <div class="icon-box bg-success bg-opacity-10 text-success"><i class="fa-solid fa-utensils"></i></div>
                    <h3 class="fw-bold">120</h3>
                    <p class="text-muted mb-0">Meals Provided</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="impact-card">
                    <div class="icon-box bg-warning bg-opacity-10 text-warning"><i class="fa-solid fa-medal"></i></div>
                    <h3 class="fw-bold">Gold</h3>
                    <p class="text-muted mb-0">Donor Rank</p>
                </div>
            </div>
        </div>

        <div class="chart-container shadow-sm">
            <h5 class="fw-bold mb-4">Donation Activity (Last 5 Months)</h5>
            
            <div class="bar-group">
                <div class="text-center">
                    <div class="bar" style="height: 40px;" data-value="2"></div>
                    <div class="bar-label">Oct</div>
                </div>
                <div class="text-center">
                    <div class="bar" style="height: 80px;" data-value="5"></div>
                    <div class="bar-label">Nov</div>
                </div>
                <div class="text-center">
                    <div class="bar" style="height: 60px;" data-value="3"></div>
                    <div class="bar-label">Dec</div>
                </div>
                <div class="text-center">
                    <div class="bar" style="height: 120px;" data-value="8"></div>
                    <div class="bar-label">Jan</div>
                </div>
                <div class="text-center">
                    <div class="bar" style="height: 160px;" data-value="12"></div>
                    <div class="bar-label">Feb</div>
                </div>
            </div>
        </div>
        
        <div class="mt-4 p-4 rounded-4 bg-white shadow-sm border-start border-primary border-5">
            <h6 class="fw-bold">Your Impact Story 📖</h6>
            <p class="small text-muted mb-0">"Thanks to your donation of 10 meal boxes on Feb 6, a local shelter was able to provide dinner to 10 children. Your kindness matters!"</p>
        </div>
    </div>

</body>
</html>