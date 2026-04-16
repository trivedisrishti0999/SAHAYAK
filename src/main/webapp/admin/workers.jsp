<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, com.sahayak.*" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String userRole = (String) session.getAttribute("userRole");
    if (!userRole.equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String userName = (String) session.getAttribute("userName");

    Connection conn = DBConnection.getConnection();
    PreparedStatement stmt = conn.prepareStatement(
        "SELECT u.id, u.full_name, u.email, u.phone, " +
        "w.id as worker_id, w.rate_per_day, w.location, w.is_available, w.is_approved, " +
        "c.name as category_name " +
        "FROM users u " +
        "JOIN workers w ON u.id = w.user_id " +
        "JOIN categories c ON w.category_id = c.id " +
        "ORDER BY w.is_approved ASC, u.full_name ASC"
    );
    ResultSet rs = stmt.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - Manage Workers</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #1e293b !important; }
        .navbar-brand { font-weight: 800; font-size: 1.5rem; }
        .card { border-radius: 12px; border: none; box-shadow: 0 2px 15px rgba(0,0,0,0.08); }
        .btn-dark-blue { background-color: #1e293b; color: white; border: none; }
        .btn-dark-blue:hover { background-color: #0f172a; color: white; }
        .badge-approved { background-color: #d1fae5; color: #065f46; padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
        .badge-pending { background-color: #fef3c7; color: #d97706; padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
    </style>
</head>
<body>
    <nav class="navbar navbar-dark navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand text-white" href="#">🤝 Sahayak Admin</a>
            <div class="ms-auto d-flex align-items-center gap-3">
                <span class="text-white">👋 Hello, <%= userName %>!</span>
                <a href="dashboard.jsp" class="btn btn-outline-light btn-sm">Dashboard</a>
                <a href="../logout" class="btn btn-light btn-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="d-flex align-items-center mb-4">
            <a href="dashboard.jsp" class="btn btn-outline-secondary btn-sm me-3">← Back</a>
            <h4 class="fw-bold mb-0">Manage Workers</h4>
        </div>

        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success">✅ Worker status updated successfully!</div>
        <% } %>

        <div class="card">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead style="background-color:#1e293b; color:white;">
                        <tr>
                            <th class="p-3">#</th>
                            <th class="p-3">Name</th>
                            <th class="p-3">Category</th>
                            <th class="p-3">Phone</th>
                            <th class="p-3">Location</th>
                            <th class="p-3">Rate/Day</th>
                            <th class="p-3">Status</th>
                            <th class="p-3">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            boolean hasWorkers = false;
                            int count = 1;
                            while (rs.next()) {
                                hasWorkers = true;
                                boolean isApproved = rs.getBoolean("is_approved");
                        %>
                        <tr>
                            <td class="p-3"><%= count++ %></td>
                            <td class="p-3 fw-semibold"><%= rs.getString("full_name") %></td>
                            <td class="p-3"><%= rs.getString("category_name") %></td>
                            <td class="p-3"><%= rs.getString("phone") %></td>
                            <td class="p-3"><%= rs.getString("location") != null ? rs.getString("location") : "Not set" %></td>
                            <td class="p-3">₹<%= rs.getString("rate_per_day") %>/day</td>
                            <td class="p-3">
                                <% if (isApproved) { %>
                                    <span class="badge-approved">✅ Approved</span>
                                <% } else { %>
                                    <span class="badge-pending">⏳ Pending</span>
                                <% } %>
                            </td>
                            <td class="p-3">
                                <% if (!isApproved) { %>
                                    <a href="../approveWorker?id=<%= rs.getInt("worker_id") %>&action=approve"
                                       class="btn btn-success btn-sm">✅ Approve</a>
                                    <a href="../approveWorker?id=<%= rs.getInt("worker_id") %>&action=reject"
                                       class="btn btn-danger btn-sm ms-1">❌ Reject</a>
                                <% } else { %>
                                    <a href="../approveWorker?id=<%= rs.getInt("worker_id") %>&action=reject"
                                       class="btn btn-warning btn-sm">🚫 Revoke</a>
                                <% } %>
                            </td>
                        </tr>
                        <% } %>
                        <% if (!hasWorkers) { %>
                        <tr>
                            <td colspan="8" class="text-center p-5 text-muted">
                                No workers registered yet!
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
