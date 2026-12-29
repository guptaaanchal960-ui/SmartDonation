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
    <title>Notifications | Smart Donation</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1e293b; --bg: #f8fafc; --primary: #3b82f6; }
        body { font-family: 'Poppins', sans-serif; background: var(--bg); }
        .sidebar { width: 260px; height: 100vh; position: fixed; background: var(--sidebar-bg); color: white; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        /* 🔔 Notification Styling */
        .notif-card { 
            background: white; 
            border-radius: 15px; 
            padding: 20px; 
            margin-bottom: 15px; 
            border: none; 
            border-left: 5px solid transparent;
            transition: 0.3s;
            display: flex;
            align-items: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.03);
        }
        .notif-card.unread { border-left-color: var(--primary); background: #f0f7ff; }
        .notif-card.success { border-left-color: #10b981; }
        .notif-icon { 
            width: 50px; height: 50px; border-radius: 12px; 
            display: flex; align-items: center; justify-content: center; 
            font-size: 1.2rem; margin-right: 20px; 
        }
        .time-ago { font-size: 0.75rem; color: #94a3b8; }
    </style>
</head>
<body>

    <div class="sidebar shadow">
        <div class="p-4 text-center fw-bold border-bottom border-secondary" style="color: #60a5fa; font-size: 1.4rem;">🌟 SmartDonation</div>
        <nav class="nav flex-column mt-3 px-3">
            <a class="nav-link text-white-50 p-3 mb-2" href="donor_dashboard.jsp"><i class="fa-solid fa-gauge-high me-2"></i> Dashboard</a>
            <a class="nav-link text-white p-3 bg-primary bg-opacity-25 rounded-3" href="#"><i class="fa-solid fa-bell me-2"></i> Notifications</a>
            <a class="nav-link text-white-50 p-3 mb-2" href="my_donations.jsp"><i class="fa-solid fa-list-check me-2"></i> My Donations</a>
            <a class="nav-link text-white-50 p-3 mb-2" href="certificates.jsp"><i class="fa-solid fa-award me-2"></i> Certificates</a>
            <a class="nav-link text-white-50 p-3 mb-2 text-danger mt-5" href="logoutpage.jsp"><i class="fa-solid fa-power-off me-2"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold">Your Notifications 🔔</h2>
            <button class="btn btn-sm btn-outline-secondary rounded-pill">Mark all as read</button>
        </div>

        <div class="notif-card unread">
            <div class="notif-icon bg-primary bg-opacity-10 text-primary">
                <i class="fa-solid fa-truck-fast"></i>
            </div>
            <div class="flex-grow-1">
                <h6 class="fw-bold mb-1">Volunteer Assigned!</h6>
                <p class="text-muted small mb-0">Rahul Sharma is on his way to pick up your food donation (#DON-8821).</p>
                <span class="time-ago">2 minutes ago</span>
            </div>
            <a href="pick_delivery.jsp" class="btn btn-sm btn-primary rounded-pill px-3">Track</a>
        </div>

        <div class="notif-card success">
            <div class="notif-icon bg-success bg-opacity-10 text-success">
                <i class="fa-solid fa-certificate"></i>
            </div>
            <div class="flex-grow-1">
                <h6 class="fw-bold mb-1">New Certificate Earned!</h6>
                <p class="text-muted small mb-0">Congratulations <%= user %>! You've received a certificate for your 5th donation.</p>
                <span class="time-ago">1 hour ago</span>
            </div>
            <a href="certificates.jsp" class="btn btn-sm btn-outline-success rounded-pill px-3">View</a>
        </div>

        <div class="notif-card">
            <div class="notif-icon bg-warning bg-opacity-10 text-warning">
                <i class="fa-solid fa-heart"></i>
            </div>
            <div class="flex-grow-1">
                <h6 class="fw-bold mb-1">Impact Update</h6>
                <p class="text-muted small mb-0">Your last donation helped feed 10 children at the Smile Foundation.</p>
                <span class="time-ago">Yesterday</span>
            </div>
        </div>
    </div>

</body>
</html>