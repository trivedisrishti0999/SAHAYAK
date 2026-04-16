<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #f97316, #ea580c);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .card {
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            border: none;
        }
        .btn-orange {
            background-color: #f97316;
            border-color: #f97316;
            color: white;
        }
        .btn-orange:hover {
            background-color: #ea580c;
            border-color: #ea580c;
            color: white;
        }
        .brand-title {
            color: #f97316;
            font-weight: 800;
            font-size: 2rem;
        }
        .brand-subtitle {
            color: #6b7280;
            font-size: 0.9rem;
        }
        .form-control:focus {
            border-color: #f97316;
            box-shadow: 0 0 0 0.2rem rgba(249,115,22,0.25);
        }
        .input-group-text {
            background-color: #fff7ed;
            border-color: #e5e7eb;
            color: #f97316;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card p-4">
                    <div class="text-center mb-4">
                        <i class="fas fa-handshake fa-3x mb-2" style="color:#f97316;"></i>
                        <h1 class="brand-title">Sahayak</h1>
                        <p class="brand-subtitle">Connecting workers & consumers</p>
                    </div>

                    <!-- Error / Success Messages -->
                    <% if (request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger">
                            <i class="fas fa-circle-exclamation me-2"></i><%= request.getAttribute("error") %>
                        </div>
                    <% } %>
                    <% if (request.getAttribute("success") != null) { %>
                        <div class="alert alert-success">
                            <i class="fas fa-circle-check me-2"></i><%= request.getAttribute("success") %>
                        </div>
                    <% } %>

                    <form action="login" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                                <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Password</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
                            </div>
                        </div>
                        <div class="d-grid mb-3">
                            <button type="submit" class="btn btn-orange btn-lg">
                                <i class="fas fa-sign-in-alt me-2"></i>Login
                            </button>
                        </div>
                        <div class="text-center">
                            <p class="text-muted">Don't have an account?
                                <a href="register" class="text-decoration-none fw-semibold" style="color:#f97316;">
                                    <i class="fas fa-user-plus me-1"></i>Register here
                                </a>
                            </p>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
