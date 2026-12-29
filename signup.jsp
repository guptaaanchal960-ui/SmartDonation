<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up - Smart Donation Hub</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <style>
        body { margin: 0; padding: 0; overflow-x: hidden; background: #fff; font-family: 'Segoe UI', sans-serif; }
        .row { height: 100vh; }
        
        /* Left Side: Professional Donation Image */
        .side-image {
            background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), 
            url('https://images.unsplash.com/photo-1488521787991-ed7bbaae773c?ixlib=rb-4.0.3&auto=format&fit=crop&w=1470&q=80');
            background-size: cover;
            background-position: center;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: white;
            padding: 40px;
        }

        
        .form-section { 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            padding: 40px; 
            background: #fdfdfd;
        }
        
        .signup-card { width: 100%; max-width: 450px; }
        
        .btn-signup { 
            background: #27ae60; 
            color: white; 
            border-radius: 10px; 
            padding: 14px; 
            font-weight: bold; 
            border: none; 
            transition: 0.3s;
        }
        .btn-signup:hover { 
            background: #219150; 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .form-control, .form-select { 
            border-radius: 10px; 
            padding: 12px; 
            border: 1px solid #ddd;
        }
        
        .alert-exists {
            border-radius: 10px;
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeeba;
        }
    </style>
</head>
<body>

<div class="container-fluid">
    <div class="row">
        <div class="col-lg-6 d-none d-lg-flex side-image" data-aos="fade-right">
            <h1 class="display-4 fw-bold">Make a Difference</h1>
            <p class="lead text-center">Join our AI-powered donation hub and connect with those who need your help the most.</p>
        </div>

        <div class="col-lg-6 form-section" data-aos="fade-left">
            <div class="signup-card">
                <div class="mb-4">
                    <h2 class="fw-bold mb-1" style="color: #2c3e50;">Create Account</h2>
                    <p class="text-muted">Start your journey of giving today.</p>
                </div>

                <% if("exists".equals(request.getParameter("error"))) { %>
                    <div class="alert alert-exists shadow-sm mb-4" role="alert">
                        ⚠️ <b>Email already registered!</b><br>
                        This email is already in use. Try another or <a href="login.jsp" class="fw-bold text-decoration-none">Login here</a>.
                    </div>
                <% } %>

                <form action="RegisterServlet" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Full Name</label>
                        <input type="text" name="name" class="form-control" placeholder="Enter your name" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="example@mail.com" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Password</label>
                        <input type="password" name="password" class="form-control" placeholder="Create a password" required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold">I want to join as:</label>
                        <select name="role" class="form-select">
                            <option value="donor">Donor (I want to help)</option>
                            <option value="ngo">NGO (I need resources)</option>
                        </select>
                    </div>

                    <button type="submit" class="btn btn-signup w-100 shadow-sm mb-3">Sign Up & Go to Dashboard</button>
                    
                    <div class="text-center mt-3">
                        <span class="text-muted">Already have an account? </span>
                        <a href="login.jsp" class="text-decoration-none fw-bold" style="color: #2c3e50;">Login Now</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>



<script src="https://unpkg.com/aos@next/dist/aos.js"></script>
<script>
    AOS.init({
        duration: 1000,
        once: true
    });
</script>
</body>
</html>