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

@WebServlet("/bookWorker")
public class BookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        if (session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int consumerId = (int) session.getAttribute("userId");
        int workerId = Integer.parseInt(request.getParameter("workerId"));
        String bookingDate = request.getParameter("bookingDate");
        String address = request.getParameter("address");

        String sql = "INSERT INTO bookings (consumer_id, worker_id, booking_date, address, status) VALUES (?, ?, ?, ?, 'pending')";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, consumerId);
            stmt.setInt(2, workerId);
            stmt.setString(3, bookingDate);
            stmt.setString(4, address);
            stmt.executeUpdate();

            response.sendRedirect("consumer/bookings.jsp?success=true");

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Booking failed! Please try again.");
            request.getRequestDispatcher("consumer/booking.jsp").forward(request, response);
        }
    }
}