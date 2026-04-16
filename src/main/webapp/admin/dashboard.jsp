<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String userName = (String) session.getAttribute("userName");
    String userRole = (String) session.getAttribute("userRole");
    if (!userRole.equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #1e293b !important; }
        .navbar-brand { font-weight: 800; font-size: 1.5rem; }
        .card { border-radius: 12px; border: none; box-shadow: 0 2px 15px rgba(0,0,0,0.08); transition: transform 0.2s; }
        .card:hover { transform: translateY(-4px); }
        .card-icon { font-size: 2.5rem; color: #1e293b; }
        .btn-dark-blue { background-color: #1e293b; color: white; border: none; }
        .btn-dark-blue:hover { background-color: #0f172a; color: white; }
        .welcome-bar { background: linear-gradient(135deg, #1e293b, #0f172a); color: white; padding: 25px; border-radius: 16px; margin-bottom: 30px; }
        .stat-card { border-left: 4px solid #f97316; background: white; border-radius: 12px; padding: 20px; box-shadow: 0 2px 15px rgba(0,0,0,0.08); }
        .stat-icon { font-size: 2rem; color: #f97316; }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-dark navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand text-white" href="#">
                <i class="fas fa-handshake me-2"></i>Sahayak Admin
            </a>
            <div class="ms-auto d-flex align-items-center gap-3">
                <span class="text-white">
                    <i class="fas fa-user-shield me-1"></i> Hello, <%= userName %>!
                </span>
                <a href="../logout" class="btn btn-light btn-sm">
                    <i class="fas fa-sign-out-alt me-1"></i>Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">

        <!-- Welcome Bar -->
        <div class="welcome-bar">
            <h5 class="fw-bold mb-1"><i class="fas fa-gauge-high me-2"></i>Admin Dashboard</h5>
            <p class="mb-0 opacity-75">Manage workers, users and bookings from here.</p>
        </div>

        <!-- Admin Action Cards -->
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <div class="card-icon"><i class="fas fa-hard-hat"></i></div>
                    <h5 class="mt-2 fw-bold">Manage Workers</h5>
                    <p class="text-muted small">Approve or reject worker registrations</p>
                    <a href="workers.jsp" class="btn btn-dark-blue w-100">
                        <i class="fas fa-users-gear me-1"></i>View Workers
                    </a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <div class="card-icon"><i class="fas fa-users"></i></div>
                    <h5 class="mt-2 fw-bold">Manage Users</h5>
                    <p class="text-muted small">View all registered users</p>
                    <a href="users.jsp" class="btn btn-dark-blue w-100">
                        <i class="fas fa-eye me-1"></i>View Users
                    </a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <div class="card-icon"><i class="fas fa-clipboard-list"></i></div>
                    <h5 class="mt-2 fw-bold">All Bookings</h5>
                    <p class="text-muted small">View all bookings on platform</p>
                    <a href="bookings.jsp" class="btn btn-dark-blue w-100">
                        <i class="fas fa-eye me-1"></i>View Bookings
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
