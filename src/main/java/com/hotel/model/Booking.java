package com.hotel.model;

public class Booking {
    private int id;
    private String name;
    private String mobile;
    private String roomType;
    private int nights;
    private int guests;
    private boolean breakfast;
    private String bookedAt;

    // checks the input and throws an exception with a readable message if something is wrong
    public Booking(String name, String mobile, String roomType, int nights, int guests, boolean breakfast) {
        if (name == null || name.isBlank()) throw new IllegalArgumentException("Name is required");
        if (mobile == null || !mobile.matches("[0-9]{10}")) throw new IllegalArgumentException("Mobile must be 10 digits");
        if (roomPrice(roomType) == 0) throw new IllegalArgumentException("Please select a room type");
        if (nights < 1 || nights > 30) throw new IllegalArgumentException("Nights must be 1-30");
        if (guests < 1 || guests > 4) throw new IllegalArgumentException("Guests must be 1-4");

        this.name = name;
        this.mobile = mobile;
        this.roomType = roomType;
        this.nights = nights;
        this.guests = guests;
        this.breakfast = breakfast;
    }

    // price per night for each room type (same prices as the dropdown in booking.jsp); 0 means unknown type
    public static int roomPrice(String roomType) {
        if ("Standard".equals(roomType)) return 1500;
        if ("Deluxe".equals(roomType)) return 2500;
        if ("Suite".equals(roomType)) return 4000;
        return 0;
    }

    // the charges are calculated here from the booking details
    public int getRoomCharge() {
        return roomPrice(roomType) * nights;
    }

    public int getBreakfastCharge() {
        if (breakfast) return 200 * guests * nights;
        return 0;
    }

    public double getGst() {
        return (getRoomCharge() + getBreakfastCharge()) * 12 / 100.0;
    }

    public double getTotal() {
        return getRoomCharge() + getBreakfastCharge() + getGst();
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getBookedAt() { return bookedAt; }
    public void setBookedAt(String bookedAt) { this.bookedAt = bookedAt; }

    public String getName() { return name; }
    public String getMobile() { return mobile; }
    public String getRoomType() { return roomType; }
    public int getNights() { return nights; }
    public int getGuests() { return guests; }
    public boolean isBreakfast() { return breakfast; }
}
