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
    <title>My Profile | Smart Donation</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1e293b; --bg: #f8fafc; }
        body { font-family: 'Poppins', sans-serif; background: var(--bg); }
        .sidebar { width: 260px; height: 100vh; position: fixed; background: var(--sidebar-bg); color: white; }
        .main-content { margin-left: 260px; padding: 40px; }
        .profile-card { background: white; border-radius: 20px; padding: 30px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); }
        .user-avatar { width: 120px; height: 120px; border-radius: 50%; border: 5px solid #e2e8f0; margin-bottom: 20px; }
    </style>
</head>
<body>

    <div class="sidebar shadow">
        <div class="p-4 text-center fw-bold border-bottom border-secondary" style="color: #60a5fa; font-size: 1.4rem;">🌟 SmartDonation</div>
        <nav class="nav flex-column mt-3">
            <a class="nav-link text-white-50 p-3" href="donor_dashboard.jsp"><i class="fa-solid fa-gauge-high me-2"></i> Dashboard</a>
            <a class="nav-link text-white-50 p-3" href="make_donation.jsp"><i class="fa-solid fa-hand-holding-heart me-2"></i> Make Donation</a>
            <a class="nav-link text-white p-3 bg-primary bg-opacity-25" href="#"><i class="fa-solid fa-user-gear me-2"></i> My Profile</a>
            <a class="nav-link text-white-50 p-3 mt-5" href="logoutpage.jsp"><i class="fa-solid fa-power-off me-2"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content text-center text-md-start">
        <h2 class="fw-bold mb-4">My Profile Settings ⚙️</h2>
        
        <div class="profile-card">
            <div class="row align-items-center">
                <div class="col-md-3 text-center border-end">
                    <img src="https://ui-avatars.com/api/?name=<%= user %>&size=128&background=3b82f6&color=fff" class="user-avatar shadow-sm">
                    <h4><%= user %></h4>
                    <span class="badge bg-success mb-3">Verified Donor</span>
                </div>
                <div class="col-md-9 ps-md-5">
                    <form>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Full Name</label>
                                <input type="text" class="form-control" value="<%= user %>">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Email Address</label>
                                <input type="email" class="form-control" value="<%= user.toLowerCase() %>@example.com">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Phone Number</label>
                                <input type="text" class="form-control" value="+91 9876543210">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Default Pickup Address</label>
                                <input type="text" class="form-control" value="Mumbai, Maharashtra">
                            </div>
                            <div class="col-12 mt-4 text-end">
                                <button type="button" class="btn btn-primary px-4 fw-bold rounded-pill">Update Profile</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>