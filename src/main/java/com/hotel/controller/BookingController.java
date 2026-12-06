package com.hotel.controller;

import com.hotel.dao.BookingDao;
import com.hotel.model.Booking;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import java.sql.SQLException;

@Controller
public class BookingController {

    // booking form
    @GetMapping("/")
    public String form() {
        return "booking";
    }

    // the form submits here
    @GetMapping("/book")
    public String book(HttpServletRequest request) {
        try {
            Booking booking = new Booking(
                    request.getParameter("name"),
                    request.getParameter("mobile"),
                    request.getParameter("roomType"),
                    Integer.parseInt(request.getParameter("nights")),
                    Integer.parseInt(request.getParameter("guests")),
                    request.getParameter("breakfast") != null);
            int id = BookingDao.save(booking);
            // redirect so refreshing the confirmation page does not book again
            return "redirect:/confirmation?id=" + id;
        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            return "booking";
        }
    }

    // confirmation page
    @GetMapping("/confirmation")
    public String confirmation(HttpServletRequest request) throws SQLException {
        int id = Integer.parseInt(request.getParameter("id"));
        request.setAttribute("booking", BookingDao.find(id));
        return "bookingSuccess";
    }

    @GetMapping("/bookings")
    public String bookings(HttpServletRequest request) throws SQLException {
        request.setAttribute("bookings", BookingDao.findAll());
        return "bookings";
    }
}
