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
        "SELECT id, full_name, email, phone, role, created_at FROM users ORDER BY created_at DESC"
    );
    ResultSet rs = stmt.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - Manage Users</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #1e293b !important; }
        .navbar-brand { font-weight: 800; font-size: 1.5rem; }
        .card { border-radius: 12px; border: none; box-shadow: 0 2px 15px rgba(0,0,0,0.08); }
        .role-consumer { background-color: #dbeafe; color: #1e40af; padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
        .role-worker { background-color: #d1fae5; color: #065f46; padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
        .role-admin { background-color: #fee2e2; color: #991b1b; padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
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
            <h4 class="fw-bold mb-0">Manage Users</h4>
        </div>

        <div class="card">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead style="background-color:#1e293b; color:white;">
                        <tr>
                            <th class="p-3">#</th>
                            <th class="p-3">Full Name</th>
                            <th class="p-3">Email</th>
                            <th class="p-3">Phone</th>
                            <th class="p-3">Role</th>
                            <th class="p-3">Joined</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            boolean hasUsers = false;
                            int count = 1;
                            while (rs.next()) {
                                hasUsers = true;
                                String role = rs.getString("role");
                        %>
                        <tr>
                            <td class="p-3"><%= count++ %></td>
                            <td class="p-3 fw-semibold"><%= rs.getString("full_name") %></td>
                            <td class="p-3"><%= rs.getString("email") %></td>
                            <td class="p-3"><%= rs.getString("phone") %></td>
                            <td class="p-3">
                                <span class="role-<%= role %>"><%= role.toUpperCase() %></span>
                            </td>
                            <td class="p-3"><small><%= rs.getString("created_at") %></small></td>
                        </tr>
                        <% } %>
                        <% if (!hasUsers) { %>
                        <tr>
                            <td colspan="6" class="text-center p-5 text-muted">
                                No users registered yet!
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