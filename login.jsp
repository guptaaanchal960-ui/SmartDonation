<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Smart Donation Hub</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <style>
        body { margin: 0; padding: 0; overflow-x: hidden; background: #fff; font-family: 'Segoe UI', sans-serif; }
        .row { height: 100vh; }
        
        
        .side-image {
            background-image: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), 
            url('https://images.unsplash.com/photo-1593113598332-cd288d649433?ixlib=rb-4.0.3&auto=format&fit=crop&w=1470&q=80');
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
        
        .login-card { width: 100%; max-width: 420px; }
        
        .btn-login { 
            background: #2c3e50; 
            color: white; 
            border-radius: 10px; 
            padding: 14px; 
            font-weight: bold; 
            border: none; 
            transition: 0.3s;
        }
        .btn-login:hover { 
            background: #1a252f; 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        .form-control { 
            border-radius: 10px; 
            padding: 12px; 
            border: 1px solid #ddd;
        }
        
        .alert-custom {
            border-radius: 10px;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

<div class="container-fluid">
    <div class="row">
        <div class="col-lg-6 d-none d-lg-flex side-image" data-aos="fade-right">
            <h1 class="display-4 fw-bold">Welcome Back</h1>
            <p class="lead text-center">Log in to continue managing your donations and making an impact in the community.</p>
        </div>

        <div class="col-lg-6 form-section" data-aos="fade-left">
            <div class="login-card">
                <div class="mb-4">
                    <h2 class="fw-bold mb-1" style="color: #2c3e50;">Login</h2>
                    <p class="text-muted">Enter your credentials to access your account.</p>
                </div>
                
                <% if(request.getParameter("error") != null) { %>
                    <div class="alert alert-danger alert-custom shadow-sm" role="alert">
                        ⚠️ Invalid email or password. Please try again.
                    </div>
                <% } %>

                <form action="LoginServlet" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="example@mail.com" required>
                    </div>
                    
                    <div class="mb-4">
                        <div class="d-flex justify-content-between">
                            <label class="form-label fw-semibold">Password</label>
                        </div>
                        <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                    </div>
                    
                    <button type="submit" class="btn btn-login w-100 shadow-sm mb-3">Login to Dashboard</button>
                    
                    <div class="text-center mt-4">
                        <span class="text-muted">Don't have an account? </span>
                        <a href="signup.jsp" class="text-decoration-none fw-bold" style="color: #27ae60;">Sign Up Here</a>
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