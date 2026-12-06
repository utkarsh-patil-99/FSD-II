<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Hotel Room Booking</title>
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
        Standard &middot; Deluxe &middot; Suite &middot; Breakfast for every guest &middot; Up to 30 nights &middot;&nbsp;
        Standard &middot; Deluxe &middot; Suite &middot; Breakfast for every guest &middot; Up to 30 nights &middot;&nbsp;
    </div>
</div>

<div class="page">
    <h1 class="kinetic">
        <span style="--i:0">Your</span> <span style="--i:1">stay</span>
        <span style="--i:2">starts</span> <span class="accent" style="--i:3">here.</span>
    </h1>
    <p class="subtitle">Pick a room, tell us how long, and we'll keep the lights on.</p>

    <c:if test="${not empty error}">
        <div class="error"><c:out value="${error}"/></div>
    </c:if>

    <form id="bookingForm" class="box" method="get" action="${pageContext.request.contextPath}/book" data-gst-rate="0.12">
        <div class="grid">
            <label>Guest Name
                <input type="text" name="name" value="<c:out value='${param.name}'/>" required>
            </label>
            <label>Mobile Number
                <input type="tel" name="mobile" pattern="[0-9]{10}" value="<c:out value='${param.mobile}'/>" required>
            </label>
            <label>Room Type
                <select name="roomType" required>
                    <option value="">Select room</option>
                    <option value="Standard" ${param.roomType == 'Standard' ? 'selected' : ''} data-price="1500">Standard - Rs 1500/night</option>
                    <option value="Deluxe" ${param.roomType == 'Deluxe' ? 'selected' : ''} data-price="2500">Deluxe - Rs 2500/night</option>
                    <option value="Suite" ${param.roomType == 'Suite' ? 'selected' : ''} data-price="4000">Suite - Rs 4000/night</option>
                </select>
            </label>
            <label>Number of Nights
                <input type="number" name="nights" min="1" max="30" value="<c:out value='${param.nights}'/>" required>
            </label>
            <label>Number of Guests
                <input type="number" name="guests" min="1" max="4" value="<c:out value='${param.guests}'/>" required>
            </label>
        </div>

        <label class="check">
            <input type="checkbox" name="breakfast" value="yes" data-price="200" ${not empty param.breakfast ? 'checked' : ''}>
            Add breakfast (Rs 200 per guest per night)
        </label>

        <div class="total">Estimated total (incl. 12% GST): <b>Rs <span id="estimate">0.00</span></b></div>

        <button type="submit">Book Room</button>
        <button type="reset" class="button light">Clear</button>
    </form>
</div>

<script>
    // live price preview; the server recalculates the real amount
    const form = document.getElementById('bookingForm');
    function updateEstimate() {
        const roomPrice = Number(form.roomType.selectedOptions[0].dataset.price || 0);
        const nights = Number(form.nights.value) || 0;
        const guests = Number(form.guests.value) || 0;
        const breakfast = form.breakfast.checked ? Number(form.breakfast.dataset.price) * guests * nights : 0;
        const total = (roomPrice * nights + breakfast) * (1 + Number(form.dataset.gstRate));
        document.getElementById('estimate').textContent = total.toFixed(2);
    }
    form.addEventListener('input', updateEstimate);
    form.addEventListener('reset', () => setTimeout(updateEstimate));
    updateEstimate();
</script>
</body>
</html>
