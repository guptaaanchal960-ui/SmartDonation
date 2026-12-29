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
    <title>My Certificates | Smart Donation</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1e293b; --bg: #f8fafc; }
        body { font-family: 'Poppins', sans-serif; background: var(--bg); }
        .sidebar { width: 260px; height: 100vh; position: fixed; background: var(--sidebar-bg); color: white; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        /* 🏆 Professional Certificate Design (No Image Version) */
        .cert-card { 
            background: #fff; 
            border: 20px solid #1e293b; 
            padding: 60px 50px; /* Padding thoda badha diya hai */
            position: relative; 
            box-shadow: 0 15px 40px rgba(0,0,0,0.1); 
            text-align: center; 
            max-width: 850px;
            margin: auto;
        }
        .cert-header { color: #b8860b; font-size: 2.8rem; font-weight: bold; margin-bottom: 20px; text-transform: uppercase; }
        .cert-name { font-size: 3rem; font-weight: bold; color: #3b82f6; border-bottom: 3px solid #3b82f6; display: inline-block; padding: 0 40px; margin: 30px 0; }
        
        /* 🖨️ PRINT LOGIC */
        @media print {
            .sidebar, .nav-link, .btn-download, h2, .no-print { display: none !important; }
            .main-content { margin-left: 0 !important; padding: 0 !important; }
            body { background: white !important; }
            .cert-card { border: 15px solid #1e293b !important; box-shadow: none !important; margin-top: 50px !important; }
        }
    </style>
</head>
<body>

    <div class="sidebar shadow no-print">
        <div class="p-4 text-center fw-bold border-bottom border-secondary" style="color: #60a5fa; font-size: 1.4rem;">🌟 SmartDonation</div>
        <nav class="nav flex-column mt-3 px-3">
            <a class="nav-link text-white-50 p-3 mb-2" href="donor_dashboard.jsp"><i class="fa-solid fa-gauge-high me-2"></i> Dashboard</a>
            <a class="nav-link text-white-50 p-3 mb-2" href="make_donation.jsp"><i class="fa-solid fa-hand-holding-heart me-2"></i> Make Donation</a>
            <a class="nav-link text-white-50 p-3 mb-2" href="my_donations.jsp"><i class="fa-solid fa-list-check me-2"></i> My Donations</a>
            <a class="nav-link p-3 mb-2 bg-primary bg-opacity-25 text-white shadow-sm" href="#"><i class="fa-solid fa-award me-2"></i> Certificates</a>
            <a class="nav-link p-3 mb-2 text-danger mt-5" href="logoutpage.jsp"><i class="fa-solid fa-power-off me-2"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 class="fw-bold mb-4 no-print text-center text-md-start">Honors & Recognition 🏆</h2>
        
        <div class="cert-card" id="printableCertificate">
            <div class="cert-header">Certificate of Appreciation</div>
            <p class="fs-4 text-muted">This is proudly presented to</p>
            
            <div class="cert-name"><%= user %></div>
            
            <p class="mt-4 fs-5 px-4" style="line-height: 1.8;">
                For your exceptional kindness and generous contribution. <br>
                Your support has helped provide food and essentials to those in need. <br>
                Your commitment to the community is truly commendable.
            </p>
            
            <div style="height: 60px;"></div> 
            
            <div class="d-flex justify-content-between mt-5 border-top pt-4 px-5">
                <div class="text-start">
                    <small class="text-muted d-block">Issued Date:</small>
                    <strong class="fs-5">10 Feb 2026</strong>
                </div>
                <div class="text-end">
                    <small class="text-muted d-block">Authorized by:</small>
                    <strong class="fs-5" style="color: #b8860b;">Smart Donation Org.</strong>
                </div>
            </div>
        </div>
        
        <div class="text-center mt-5 no-print">
            <button class="btn btn-primary btn-lg px-5 shadow-lg rounded-pill btn-download" onclick="window.print()">
                <i class="fa-solid fa-print me-2"></i> Print Certificate
            </button>
        </div>
    </div>
</body>
</html>