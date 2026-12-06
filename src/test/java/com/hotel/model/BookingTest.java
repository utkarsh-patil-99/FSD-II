package com.hotel.model;

import org.junit.Test;

import static org.junit.Assert.assertEquals;

public class BookingTest {

    @Test
    public void computesChargesWithBreakfastAndGst() {
        Booking b = new Booking("Asha", "9876543210", "Deluxe", 2, 3, true);

        assertEquals(5000, b.getRoomCharge());
        assertEquals(1200, b.getBreakfastCharge());
        assertEquals(744.0, b.getGst(), 0.001);
        assertEquals(6944.0, b.getTotal(), 0.001);
    }

    @Test
    public void noBreakfastChargeWhenNotChosen() {
        Booking b = new Booking("Asha", "9876543210", "Standard", 1, 2, false);

        assertEquals(0, b.getBreakfastCharge());
        assertEquals(1680.0, b.getTotal(), 0.001);
    }

    @Test(expected = IllegalArgumentException.class)
    public void rejectsMoreThanFourGuests() {
        new Booking("Asha", "9876543210", "Suite", 1, 5, false);
    }

    @Test(expected = IllegalArgumentException.class)
    public void rejectsMoreThanThirtyNights() {
        new Booking("Asha", "9876543210", "Suite", 31, 1, false);
    }

    @Test(expected = IllegalArgumentException.class)
    public void rejectsBadMobile() {
        new Booking("Asha", "12345", "Suite", 1, 1, false);
    }

    @Test(expected = IllegalArgumentException.class)
    public void rejectsUnknownRoomType() {
        new Booking("Asha", "9876543210", "Penthouse", 1, 1, false);
    }
}
