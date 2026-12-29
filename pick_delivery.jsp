<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Track Donation | Smart Donation</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1e293b; --bg: #f8fafc; --primary: #3b82f6; }
        body { font-family: 'Poppins', sans-serif; background: var(--bg); }
        .sidebar { width: 260px; height: 100vh; position: fixed; background: var(--sidebar-bg); color: white; }
        .main-content { margin-left: 260px; padding: 40px; }
        .tracking-card { background: white; border-radius: 20px; padding: 30px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); }
        
        /* 📍 Progress Bar Style */
        .step-container { display: flex; justify-content: space-between; position: relative; margin-bottom: 50px; }
        .step-container::before { content: ''; position: absolute; top: 25px; left: 5%; width: 90%; height: 4px; background: #e2e8f0; z-index: 1; }
        .step { width: 50px; height: 50px; background: white; border: 4px solid #e2e8f0; border-radius: 50%; z-index: 2; display: flex; align-items: center; justify-content: center; font-weight: bold; }
        .step.active { border-color: var(--primary); color: var(--primary); }
        .step.completed { background: var(--primary); border-color: var(--primary); color: white; }
    </style>
</head>
<body>

    <div class="sidebar shadow no-print">
        <div class="p-4 text-center fw-bold border-bottom border-secondary" style="color: #60a5fa; font-size: 1.4rem;">🌟 SmartDonation</div>
        <nav class="nav flex-column mt-3 px-3">
            <a class="nav-link text-white-50 p-3 mb-2" href="donor_dashboard.jsp"><i class="fa-solid fa-gauge-high me-2"></i> Dashboard</a>
            <a class="nav-link text-white p-3 bg-primary bg-opacity-25 shadow-sm" href="my_donations.jsp"><i class="fa-solid fa-list-check me-2"></i> My Donations</a>
            <a class="nav-link text-white-50 p-3 mb-2" href="logoutpage.jsp"><i class="fa-solid fa-power-off me-2"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 class="fw-bold mb-4">Track Your Donation 🚚</h2>
        
        <div class="tracking-card">
            <div class="d-flex justify-content-between mb-5">
                <div>
                    <h5 class="fw-bold mb-0">Donation ID: #DON-8821</h5>
                    <span class="text-muted small">Estimated Pickup: Today, 02:30 PM</span>
                </div>
                <div class="text-end text-primary fw-bold">Status: Volunteer En Route</div>
            </div>

            <div class="step-container">
                <div class="step completed"><i class="fa-solid fa-check"></i></div>
                <div class="step active">2</div>
                <div class="step">3</div>
                <div class="step">4</div>
            </div>
            <div class="d-flex justify-content-between text-muted small fw-bold mb-5">
                <span>Request Confirmed</span>
                <span class="text-primary">Out for Pickup</span>
                <span>Picked Up</span>
                <span>Delivered</span>
            </div>

            <div class="p-4 rounded-4" style="background: #eff6ff;">
                <div class="row align-items-center">
                    <div class="col-md-2 text-center">
                        <img src="https://ui-avatars.com/api/?name=Rahul+Volunteer&background=3b82f6&color=fff" class="rounded-circle shadow-sm" width="80">
                    </div>
                    <div class="col-md-7">
                        <h6 class="fw-bold mb-1">Your Volunteer: Rahul Sharma</h6>
                        <p class="text-muted small mb-0"><i class="fa-solid fa-star text-warning"></i> 4.9 Rating | 150+ Donations Handled</p>
                    </div>
                    <div class="col-md-3 text-end">
                        <a href="tel:123456789" class="btn btn-primary rounded-pill"><i class="fa-solid fa-phone me-2"></i> Call Rahul</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>