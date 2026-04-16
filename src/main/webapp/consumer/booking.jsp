<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String userRole = (String) session.getAttribute("userRole");
    if (!userRole.equals("consumer")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String userName = (String) session.getAttribute("userName");
    String workerId = request.getParameter("workerId");
    String workerName = request.getParameter("workerName");
    String rate = request.getParameter("rate");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - Book Worker</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #f97316 !important; }
        .navbar-brand { font-weight: 800; font-size: 1.5rem; }
        .card { border-radius: 12px; border: none; box-shadow: 0 2px 15px rgba(0,0,0,0.08); }
        .btn-orange { background-color: #f97316; color: white; border: none; }
        .btn-orange:hover { background-color: #ea580c; color: white; }
        .worker-info { background: linear-gradient(135deg, #f97316, #ea580c); border-radius: 12px; color: white; padding: 20px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <nav class="navbar navbar-dark navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand text-white" href="#">🤝 Sahayak</a>
            <div class="ms-auto d-flex align-items-center gap-3">
                <span class="text-white">👋 Hello, <%= userName %>!</span>
                <a href="../logout" class="btn btn-light btn-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="d-flex align-items-center mb-4">
            <a href="javascript:history.back()" class="btn btn-outline-secondary btn-sm me-3">← Back</a>
            <h4 class="fw-bold mb-0">Book Worker</h4>
        </div>

        <div class="row justify-content-center">
            <div class="col-md-6">

                <!-- Worker Info -->
                <div class="worker-info">
                    <h5 class="fw-bold mb-1">👷 <%= workerName %></h5>
                    <p class="mb-0">💰 Rate: ₹<%= rate %>/day</p>
                </div>

                <!-- Error / Success -->
                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
                <% } %>
                <% if (request.getAttribute("success") != null) { %>
                    <div class="alert alert-success"><%= request.getAttribute("success") %></div>
                <% } %>

                <!-- Booking Form -->
                <div class="card p-4">
                    <form action="../bookWorker" method="post">
                        <input type="hidden" name="workerId" value="<%= workerId %>">

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Booking Date</label>
                            <input type="date" name="bookingDate" class="form-control" required
                                   min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Your Address</label>
                            <textarea name="address" class="form-control" rows="3" 
                                      placeholder="Enter your full address where work needs to be done" required></textarea>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Total Amount</label>
                            <div class="form-control bg-light fw-bold" style="color:#f97316;">₹<%= rate %>/day</div>
                        </div>

                        <div class="d-grid">
                            <button type="submit" class="btn btn-orange btn-lg">Confirm Booking</button>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>
</body>
</html>