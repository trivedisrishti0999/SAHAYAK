<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, com.sahayak.*" %>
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
    int consumerId = (int) session.getAttribute("userId");

    Connection conn = DBConnection.getConnection();
    PreparedStatement stmt = conn.prepareStatement(
        "SELECT b.id, b.booking_date, b.address, b.status, b.created_at, " +
        "u.full_name as worker_name, c.name as category_name, w.rate_per_day " +
        "FROM bookings b " +
        "JOIN workers w ON b.worker_id = w.id " +
        "JOIN users u ON w.user_id = u.id " +
        "JOIN categories c ON w.category_id = c.id " +
        "WHERE b.consumer_id = ? ORDER BY b.created_at DESC"
    );
    stmt.setInt(1, consumerId);
    ResultSet rs = stmt.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - My Bookings</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #f97316 !important; }
        .navbar-brand { font-weight: 800; font-size: 1.5rem; }
        .card { border-radius: 12px; border: none; box-shadow: 0 2px 15px rgba(0,0,0,0.08); }
        .btn-orange { background-color: #f97316; color: white; border: none; }
        .btn-orange:hover { background-color: #ea580c; color: white; }
        .status-pending { background-color: #fef3c7; color: #d97706; padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
        .status-accepted { background-color: #d1fae5; color: #065f46; padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
        .status-rejected { background-color: #fee2e2; color: #991b1b; padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
        .status-completed { background-color: #dbeafe; color: #1e40af; padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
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
            <a href="dashboard.jsp" class="btn btn-outline-secondary btn-sm me-3">← Back</a>
            <h4 class="fw-bold mb-0">My Bookings</h4>
        </div>

        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success">✅ Booking confirmed successfully! Waiting for worker to accept.</div>
        <% } %>

        <div class="card">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead style="background-color:#f97316; color:white;">
                        <tr>
                            <th class="p-3">#</th>
                            <th class="p-3">Worker</th>
                            <th class="p-3">Category</th>
                            <th class="p-3">Date</th>
                            <th class="p-3">Rate</th>
                            <th class="p-3">Address</th>
                            <th class="p-3">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            boolean hasBookings = false;
                            int count = 1;
                            while (rs.next()) {
                                hasBookings = true;
                                String status = rs.getString("status");
                        %>
                        <tr>
                            <td class="p-3"><%= count++ %></td>
                            <td class="p-3 fw-semibold"><%= rs.getString("worker_name") %></td>
                            <td class="p-3"><%= rs.getString("category_name") %></td>
                            <td class="p-3"><%= rs.getString("booking_date") %></td>
                            <td class="p-3">₹<%= rs.getString("rate_per_day") %>/day</td>
                            <td class="p-3"><small><%= rs.getString("address") %></small></td>
                            <td class="p-3">
                                <span class="status-<%= status %>"><%= status.toUpperCase() %></span>
                            </td>
                        </tr>
                        <% } %>
                        <% if (!hasBookings) { %>
                        <tr>
                            <td colspan="7" class="text-center p-5 text-muted">
                                No bookings yet! <a href="dashboard.jsp" style="color:#f97316;">Find a worker</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
<%
    rs.close();
    stmt.close();
    conn.close();
%>