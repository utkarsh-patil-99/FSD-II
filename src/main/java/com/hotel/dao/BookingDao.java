package com.hotel.dao;

import com.hotel.db.DBConn;
import com.hotel.model.Booking;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

// all SQL for the booking table; try (...) closes the connection automatically
public class BookingDao {

    // saves the booking and returns its new id
    public static int save(Booking b) throws SQLException {
        String sql = "INSERT INTO booking (name, mobile, room_type, nights, guests, breakfast) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConn.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, b.getName());
            ps.setString(2, b.getMobile());
            ps.setString(3, b.getRoomType());
            ps.setInt(4, b.getNights());
            ps.setInt(5, b.getGuests());
            ps.setBoolean(6, b.isBreakfast());
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            keys.next();
            return keys.getInt(1);
        }
    }

    // returns the booking with this id, or null if there is none
    public static Booking find(int id) throws SQLException {
        try (Connection con = DBConn.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM booking WHERE id = ?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? toBooking(rs) : null;
        }
    }

    // returns all bookings, newest first
    public static ArrayList<Booking> findAll() throws SQLException {
        ArrayList<Booking> list = new ArrayList<>();
        try (Connection con = DBConn.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM booking ORDER BY id DESC")) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(toBooking(rs));
            }
        }
        return list;
    }

    private static Booking toBooking(ResultSet rs) throws SQLException {
        Booking b = new Booking(rs.getString("name"), rs.getString("mobile"), rs.getString("room_type"),
                rs.getInt("nights"), rs.getInt("guests"), rs.getBoolean("breakfast"));
        b.setId(rs.getInt("id"));
        b.setBookedAt(rs.getString("booked_at"));
        return b;
    }
}
