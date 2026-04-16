package com.sahayak;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/approveWorker")
public class ApproveWorkerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        if (session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String userRole = (String) session.getAttribute("userRole");
        if (!userRole.equals("admin")) {
            response.sendRedirect("login.jsp");
            return;
        }

        int workerId = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action");

        boolean isApproved = action.equals("approve");

        String sql = "UPDATE workers SET is_approved = ? WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setBoolean(1, isApproved);
            stmt.setInt(2, workerId);
            stmt.executeUpdate();

            response.sendRedirect("admin/workers.jsp?success=true");

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("admin/workers.jsp");
        }
    }
}
