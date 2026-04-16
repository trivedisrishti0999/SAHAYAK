<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String userName = (String) session.getAttribute("userName");
    String userRole = (String) session.getAttribute("userRole");
    if (!userRole.equals("consumer")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - Consumer Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #f97316 !important; }
        .navbar-brand { font-weight: 800; font-size: 1.5rem; }
        .card { border-radius: 12px; border: none; box-shadow: 0 2px 15px rgba(0,0,0,0.08); transition: transform 0.2s; }
        .card:hover { transform: translateY(-4px); }
        .card-icon { font-size: 2.5rem; color: #f97316; }
        .btn-orange { background-color: #f97316; color: white; border: none; }
        .btn-orange:hover { background-color: #ea580c; color: white; }
        .welcome-bar { background: linear-gradient(135deg, #f97316, #ea580c); color: white; padding: 25px; border-radius: 16px; margin-bottom: 30px; }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-dark navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand text-white" href="#">
                <i class="fas fa-handshake me-2"></i>Sahayak
            </a>
            <div class="ms-auto d-flex align-items-center gap-3">
                <span class="text-white">
                    <i class="fas fa-user-circle me-1"></i> Hello, <%= userName %>!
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
            <h5 class="fw-bold mb-1"><i class="fas fa-sun me-2"></i>Welcome back, <%= userName %>!</h5>
            <p class="mb-0 opacity-75">What service are you looking for today?</p>
        </div>

        <!-- Category Cards -->
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <div class="card-icon"><i class="fas fa-broom"></i></div>
                    <h5 class="mt-2 fw-bold">Maid</h5>
                    <p class="text-muted small">House cleaning & household work</p>
                    <a href="workers.jsp?category=1" class="btn btn-orange w-100">
                        <i class="fas fa-search me-1"></i>Find Maid
                    </a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <div class="card-icon"><i class="fas fa-wrench"></i></div>
                    <h5 class="mt-2 fw-bold">Plumber</h5>
                    <p class="text-muted small">Pipe fitting & plumbing repairs</p>
                    <a href="workers.jsp?category=2" class="btn btn-orange w-100">
                        <i class="fas fa-search me-1"></i>Find Plumber
                    </a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <div class="card-icon"><i class="fas fa-bolt"></i></div>
                    <h5 class="mt-2 fw-bold">Electrician</h5>
                    <p class="text-muted small">Electrical work & repairs</p>
                    <a href="workers.jsp?category=3" class="btn btn-orange w-100">
                        <i class="fas fa-search me-1"></i>Find Electrician
                    </a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <div class="card-icon"><i class="fas fa-hammer"></i></div>
                    <h5 class="mt-2 fw-bold">Carpenter</h5>
                    <p class="text-muted small">Wood work & furniture repairs</p>
                    <a href="workers.jsp?category=4" class="btn btn-orange w-100">
                        <i class="fas fa-search me-1"></i>Find Carpenter
                    </a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <div class="card-icon"><i class="fas fa-hard-hat"></i></div>
                    <h5 class="mt-2 fw-bold">Daily Worker</h5>
                    <p class="text-muted small">General daily wage labor</p>
                    <a href="workers.jsp?category=5" class="btn btn-orange w-100">
                        <i class="fas fa-search me-1"></i>Find Worker