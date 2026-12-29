<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("userName") == null) {
        response.sendRedirect("login.jsp");
    }
    String user = (String) session.getAttribute("userName");
    // Random ID generate kar rahe hain project demo ke liye
    long donationId = (long) (Math.random() * 1000000);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Donation Confirmed | Smart Donation</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <style>
        body { background: #f8fafc; font-family: 'Poppins', sans-serif; display: flex; align-items: center; justify-content: center; height: 100vh; }
        .success-card { background: white; border-radius: 30px; padding: 50px; text-align: center; box-shadow: 0 20px 40px rgba(0,0,0,0.1); max-width: 600px; }
        .check-icon { font-size: 80px; color: #22c55e; margin-bottom: 20px; }
        .donation-id { background: #f1f5f9; padding: 10px 20px; border-radius: 10px; font-family: monospace; font-weight: bold; font-size: 1.2rem; display: inline-block; margin-top: 15px; }
        .btn-home { background: #3b82f6; color: white; border-radius: 12px; padding: 12px 30px; font-weight: bold; transition: 0.3s; text-decoration: none; }
        .btn-home:hover { background: #2563eb; transform: translateY(-3px); color: white; }
    </style>
</head>
<body>

    <div class="success-card" data-aos="zoom-in">
        <div class="check-icon">
            <i class="fa-solid fa-circle-check"></i>
        </div>
        <h1 class="fw-bold">Thank You, <%= user %>! ❤️</h1>
        <p class="text-muted fs-5">Your donation request has been successfully received. You're a hero in someone's life today!</p>
        
        <div class="my-4">
            <p class="mb-1 text-uppercase small fw-bold text-muted">Tracking ID</p>
            <div class="donation-id text-primary">#DON-<%= donationId %></div>
        </div>

        <div class="alert alert-info border-0 rounded-4 text-start">
            <i class="fa-solid fa-truck-fast me-2"></i> <strong>What's Next?</strong><br>
            <small>Our volunteer will contact you within 30 minutes to confirm the pickup time. Keep your items ready!</small>
        </div>

        <div class="mt-5 d-flex gap-3 justify-content-center">
            <a href="donor_dashboard.jsp" class="btn-home">Go to Dashboard</a>
            <a href="my_donations.jsp" class="btn btn-outline-secondary rounded-pill px-4 fw-bold">View History</a>
        </div>
    </div>

    <script src="https://unpkg.com/aos@next/dist/aos.js"></script>
    <script>AOS.init();</script>
</body>
</html>