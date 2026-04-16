<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, com.sahayak.*" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String userRole = (String) session.getAttribute("userRole");
    if (!userRole.equals("worker")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String userName = (String) session.getAttribute("userName");
    int userId = (int) session.getAttribute("userId");

    // Get existing worker profile if any
    Connection conn = DBConnection.getConnection();
    PreparedStatement stmt = conn.prepareStatement(
        "SELECT w.*, c.name as category_name FROM workers w " +
        "JOIN categories c ON w.category_id = c.id " +
        "WHERE w.user_id = ?"
    );
    stmt.setInt(1, userId);
    ResultSet rs = stmt.executeQuery();

    boolean hasProfile = rs.next();

    // Get all categories
    PreparedStatement catStmt = conn.prepareStatement("SELECT * FROM categories");
    ResultSet catRs = catStmt.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - My Profile</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #f97316 !important; }
        .navbar-brand { font-weight: 800; font-size: 1.5rem; }
        .card { border-radius: 12px; border: none; box-shadow: 0 2px 15px rgba(0,0,0,0.08); }
        .btn-orange { background-color: #f97316; color: white; border: none; }
        .btn-orange:hover { background-color: #ea580c; color: white; }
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
            <h4 class="fw-bold mb-0">My Profile</h4>
        </div>

        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success">✅ Profile updated successfully! Waiting for admin approval.</div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
        <% } %>

        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4">
                    <h5 class="fw-bold mb-4">
                        <%= hasProfile ? "Update Your Profile" : "Complete Your Profile" %>
                    </h5>
                    <form action="../saveProfile" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Your Skill / Category</label>
                            <select name="categoryId" class="form-select" required>
                                <option value="">-- Select your skill --</option>
                                <%
                                    while (catRs.next()) {
                                        int catId = catRs.getInt("id");
                                        String catName = catRs.getString("name");
                                        String selected = "";
                                        if (hasProfile && rs.getInt("category_id") == catId) {
                                            selected = "selected";
                                        }
                                %>
                                <option value="<%= catId %>" <%= selected %>><%= catName %></option>
                                <% } %>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Rate Per Day (₹)</label>
                            <input type="number" name="ratePerDay" class="form-control"
                                   placeholder="Enter your daily rate in rupees"
                                   value="<%= hasProfile ? rs.getString("rate_per_day") : "" %>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Your Location</label>
                            <input type="text" name="location" class="form-control"
                                   placeholder="Enter your city or area"
                                   value="<%= hasProfile && rs.getString("location") != null ? rs.getString("location") : "" %>">
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Availability</label>
                            <select name="isAvailable" class="form-select">
                                <option value="1" <%= hasProfile && rs.getBoolean("is_available") ? "selected" : "" %>>✅ Available</option>
                                <option value="0" <%= hasProfile && !rs.getBoolean("is_available") ? "selected" : "" %>>❌ Not Available</option>
                            </select>
                        </div>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-orange btn-lg">
                                <%= hasProfile ? "Update Profile" : "Save Profile" %>
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
<%
    rs.close();
    catRs.close();
    conn.close();
%>