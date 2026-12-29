<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("userName") == null) {
        response.sendRedirect("login.jsp");
    }
    String user = (String) session.getAttribute("userName");
    // Slider se aane wali category ko catch karna
    String selectedCat = request.getParameter("cat"); 
    if(selectedCat == null) selectedCat = ""; 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Make a Donation | Smart Donation</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1e293b; --accent: #3b82f6; --bg: #f1f5f9; }
        body { font-family: 'Poppins', sans-serif; background: var(--bg); }
        .sidebar { width: 260px; height: 100vh; position: fixed; background: var(--sidebar-bg); color: white; }
        .main-content { margin-left: 260px; padding: 40px; }
        .donation-card { background: white; border-radius: 20px; padding: 30px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.05); }
        .form-label { font-weight: 600; color: #475569; }
        .btn-donate { background: var(--accent); color: white; padding: 12px 30px; border-radius: 10px; font-weight: bold; width: 100%; transition: 0.3s; border: none; }
        .btn-donate:hover { background: #2563eb; transform: translateY(-2px); }
        .nav-link { color: #94a3b8; }
        .nav-link:hover { color: white; }
    </style>
</head>
<body>

    <div class="sidebar shadow">
        <div class="p-4 text-center fw-bold border-bottom border-secondary" style="color: #60a5fa; font-size: 1.4rem;">🌟 SmartDonation</div>
        <nav class="nav flex-column mt-3">
            <a class="nav-link p-3" href="donor_dashboard.jsp"><i class="fa-solid fa-gauge-high me-2"></i> Dashboard</a>
            <a class="nav-link p-3 bg-primary bg-opacity-25 text-white" href="#"><i class="fa-solid fa-hand-holding-heart me-2"></i> Make Donation</a>
            <a class="nav-link p-3" href="my_donations.jsp"><i class="fa-solid fa-list-check me-2"></i> My History</a>
            <a class="nav-link p-3 text-danger mt-5" href="logoutpage.jsp"><i class="fa-solid fa-power-off me-2"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <div class="container-fluid">
            <h2 class="fw-bold mb-4">Create a New Donation 🎁</h2>
            
            <div class="row">
                <div class="col-lg-8">
                    <div class="donation-card">
                        <form action="SaveDonationServlet" method="POST">
                             <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">What would you like to donate?</label>
                                    <select name="category" class="form-select form-control-lg shadow-sm">
                                        <option value="food" <%= selectedCat.equals("food") ? "selected" : "" %>>Food Donation</option>
                                        <option value="edu" <%= selectedCat.equals("edu") ? "selected" : "" %>>Education Support</option>
                                        <option value="oldage" <%= selectedCat.equals("oldage") ? "selected" : "" %>>Old Age Care</option>
                                        <option value="books" <%= selectedCat.equals("books") ? "selected" : "" %>>Book Donation</option>
                                        <option value="clothes" <%= selectedCat.equals("clothes") ? "selected" : "" %>>Clothes Donation</option>
                                        <option value="medical" <%= selectedCat.equals("medical") ? "selected" : "" %>>Medical Help</option>
                                    </select>
                                </div>
                                
                                <div class="col-md-6">
                                    <label class="form-label">Item Name / Title</label>
                                    <input type="text" name="title" class="form-control form-control-lg shadow-sm" placeholder="e.g. 10 Lunch Boxes" required>
                                </div>

                                <div class="col-12">
                                    <label class="form-label">Quantity / Description</label>
                                    <textarea name="description" class="form-control shadow-sm" rows="3" placeholder="Describe what you are donating..."></textarea>
                                </div>

                                <div class="col-12">
                                    <label class="form-label">Pickup Address</label>
                                    <input type="text" name="address" class="form-control shadow-sm" placeholder="Full address for collection" required>
                                </div>

                                <div class="col-md-4">
                                    <label class="form-label">Pickup Date</label>
                                    <input type="date" name="pickup_date" class="form-control shadow-sm" required>
                                </div>

                                <div class="col-md-4">
                                    <label class="form-label">Pickup Time</label>
                                    <input type="time" name="pickup_time" class="form-control shadow-sm" required>
                                </div>

                                <div class="col-md-4">
                                    <label class="form-label">Food Freshness (Hours)</label>
                                    <select name="freshness" class="form-select shadow-sm">
                                        <option value="1-3">Fresh (1-3 hours old)</option>
                                        <option value="3-6">Safe (3-6 hours old)</option>
                                        <option value="freshly_cooked">Freshly Cooked</option>
                                    </select>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Contact Number</label>
                                    <input type="tel" name="phone" class="form-control shadow-sm" placeholder="Mobile number" required>
                                </div>

                                <div class="col-12 mt-4">
                                    <button type="submit" class="btn btn-donate shadow">Confirm Donation</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
                
                <div class="col-lg-4">
                    <div class="card border-0 rounded-4 bg-primary text-white p-4 shadow mb-4">
                        <i class="fa-solid fa-lightbulb fs-1 mb-3"></i>
                        <h5>Quick Tip!</h5>
                        <p class="small opacity-75">Ensure the items are packed properly. For food donations, please mention the preparation time.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>