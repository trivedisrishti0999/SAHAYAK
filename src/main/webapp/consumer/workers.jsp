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
    String categoryId = request.getParameter("category");
    String categoryName = "Workers";

    Connection conn = DBConnection.getConnection();

    // Get category name
    PreparedStatement catStmt = conn.prepareStatement("SELECT name FROM categories WHERE id = ?");
    catStmt.setInt(1, Integer.parseInt(categoryId));
    ResultSet catRs = catStmt.executeQuery();
    if (catRs.next()) {
        categoryName = catRs.getString("name");
    }

    // Get workers for this category
    PreparedStatement stmt = conn.prepareStatement(
        "SELECT u.id, u.full_name, u.phone, w.id as worker_id, w.rate_per_day, w.location " +
        "FROM users u JOIN workers w ON u.id = w.user_id " +
        "WHERE w.category_id = ? AND w.is_approved = TRUE AND w.is_available = TRUE"
    );
    stmt.setInt(1, Integer.parseInt(categoryId));
    ResultSet rs = stmt.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - Find <%= categoryName %></title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #f97316 !important; }
        .navbar-brand { font-weight: 800; font-size: 1.5rem; }
        .card { border-radius: 12px; border: none; box-shadow: 0 2px 15px rgba(0,0,0,0.08); }
        .btn-orange { background-color: #f97316; color: white; border: none; }
        .btn-orange:hover { background-color: #ea580c; color: white; }
        .rate-badge { background-color: #fef3c7; color: #d97706; padding: 4px 10px; border-radius: 20px; font-weight: 600; }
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
            <h4 class="fw-bold mb-0">Available <%= categoryName %>s</h4>
        </div>

        <div class="row g-4">
            <%
                boolean hasWorkers = false;
                while (rs.next()) {
                    hasWorkers = true;
            %>
            <div class="col-md-4">
                <div class="card p-4">
                    <div class="d-flex align-items-center mb-3">
                        <div style="width:50px;height:50px;background:#f97316;border-radius:50%;display:flex;align-items:center;justify-content:center;color:white;font-size:1.3rem;font-weight:700;">
                            <%= rs.getString("full_name").charAt(0) %>
                        </div>
                        <div class="ms-3">
                            <h6 class="fw-bold mb-0"><%= rs.getString("full_name") %></h6>
                            <small class="text-muted">📍 <%= rs.getString("location") != null ? rs.getString("location") : "Location not set" %></small>
                        </div>
                    </div>
                    <div class="mb-3">
                        <span class="rate-badge">₹<%= rs.getString("rate_per_day") %>/day</span>
                    </div>
                    <div class="mb-3">
                        <small class="text-muted">📞 <%= rs.getString("phone") %></small>
                    </div>
                    <a href="booking.jsp?workerId=<%= rs.getString("worker_id") %>&workerName=<%= rs.getString("full_name") %>&rate=<%= rs.getString("rate_per_day") %>" 
                       class="btn btn-orange w-100">Book Now</a>
                </div>
            </div>
            <% } %>

            <% if (!hasWorkers) { %>
            <div class="col-12">
                <div class="alert alert-info text-center p-5">
                    <h5>😔 No <%= categoryName %>s available right now</h5>
                    <p class="text-muted">Please check back later or try another category.</p>
                    <a href="dashboard.jsp" class="btn btn-orange">Go Back</a>
                </div>
            </div>
            <% } %>
        </div>
    </div>
</body>
</html>
<%
    rs.close();
    stmt.close();
    conn.close();
%>