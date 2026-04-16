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
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/saveProfile")
public class SaveProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        if (session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        double ratePerDay = Double.parseDouble(request.getParameter("ratePerDay"));
        String location = request.getParameter("location");
        boolean isAvailable = request.getParameter("isAvailable").equals("1");

        try (Connection conn = DBConnection.getConnection()) {

            // Check if worker profile already exists
            PreparedStatement checkStmt = conn.prepareStatement(
                "SELECT id FROM workers WHERE user_id = ?"
            );
            checkStmt.setInt(1, userId);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                // Update existing profile
                PreparedStatement updateStmt = conn.prepareStatement(
                    "UPDATE workers SET category_id=?, rate_per_day=?, location=?, is_available=?, is_approved=FALSE WHERE user_id=?"
                );
                updateStmt.setInt(1, categoryId);
                updateStmt.setDouble(2, ratePerDay);
                updateStmt.setString(3, location);
                updateStmt.setBoolean(4, isAvailable);
                updateStmt.setInt(5, userId);
                updateStmt.executeUpdate();
            } else {
                // Insert new profile
                PreparedStatement insertStmt = conn.prepareStatement(
                    "INSERT INTO workers (user_id, category_id, rate_per_day, location, is_available, is_approved) VALUES (?, ?, ?, ?, ?, FALSE)"
                );
                insertStmt.setInt(1, userId);
                insertStmt.setInt(2, categoryId);
                insertStmt.setDouble(3, ratePerDay);
                insertStmt.setString(4, location);
                insertStmt.setBoolean(5, isAvailable);
                insertStmt.executeUpdate();
            }

            request.setAttribute("success", "Profile saved successfully!");
            request.getRequestDispatcher("worker/profile.jsp").forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to save profile! Please try again.");
            request.getRequestDispatcher("worker/profile.jsp").forward(request, response);
        }
    }
}
