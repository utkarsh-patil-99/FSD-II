<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Booking Confirmed</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<nav>
    <span class="logo">Grand Stay</span>
    <a href="${pageContext.request.contextPath}/">Book a Room</a>
    <a href="${pageContext.request.contextPath}/bookings">All Bookings</a>
</nav>
<div class="marquee" aria-hidden="true">
    <div class="marquee-track">
        Thank you for staying with us &middot; See you soon &middot; Check-in from 12 noon &middot;&nbsp;
        Thank you for staying with us &middot; See you soon &middot; Check-in from 12 noon &middot;&nbsp;
    </div>
</div>

<div class="page">
    <c:choose>
        <c:when test="${empty booking}">
            <h1 class="kinetic"><span style="--i:0">Booking</span> <span class="accent" style="--i:1">not found.</span></h1>
        </c:when>
        <c:otherwise>
            <h1 class="kinetic">
                <span style="--i:0">Your</span> <span style="--i:1">room</span>
                <span style="--i:2">is</span> <span class="accent" style="--i:3">ready.</span>
            </h1>
            <p class="subtitle">Booking #${booking.id} is confirmed.</p>
            <div class="box">
                <table class="receipt">
                    <tr><td>Booking ID</td><td>#${booking.id}</td></tr>
                    <tr><td>Guest Name</td><td><c:out value="${booking.name}"/></td></tr>
                    <tr><td>Mobile</td><td><c:out value="${booking.mobile}"/></td></tr>
                    <tr><td>Room Type</td><td><c:out value="${booking.roomType}"/></td></tr>
                    <tr><td>Nights</td><td>${booking.nights}</td></tr>
                    <tr><td>Guests</td><td>${booking.guests}</td></tr>
                    <tr><td>Breakfast</td><td>${booking.breakfast ? 'Yes' : 'No'}</td></tr>
                    <tr><td>Room Charge</td><td>Rs ${booking.roomCharge}</td></tr>
                    <tr><td>Breakfast Charge</td><td>Rs ${booking.breakfastCharge}</td></tr>
                    <tr><td>GST (12%)</td><td>Rs ${booking.gst}</td></tr>
                    <tr class="grand"><td>Total Amount</td><td>Rs ${booking.total}</td></tr>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
    <div class="actions">
        <a class="button" href="${pageContext.request.contextPath}/">Book Another Room</a>
        <a class="button light" href="${pageContext.request.contextPath}/bookings">View All Bookings</a>
    </div>
</div>
</body>
</html>
