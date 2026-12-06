<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>All Bookings</title>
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
        Every guest &middot; Every night &middot; Every booking &middot;&nbsp;
        Every guest &middot; Every night &middot; Every booking &middot;&nbsp;
    </div>
</div>

<div class="page">
    <h1 class="kinetic">
        <span style="--i:0">The</span> <span class="accent" style="--i:1">guest</span>
        <span style="--i:2">book.</span>
    </h1>
    <p class="subtitle">All bookings, newest first.</p>

    <div class="box">
        <c:choose>
            <c:when test="${empty bookings}"><p>No bookings yet.</p></c:when>
            <c:otherwise>
                <table>
                    <tr><th>ID</th><th>Guest</th><th>Room</th><th>Nights</th><th>Guests</th><th>Breakfast</th><th>Total (Rs)</th><th>Booked At</th></tr>
                    <c:forEach var="b" items="${bookings}">
                        <tr>
                            <td><a href="${pageContext.request.contextPath}/confirmation?id=${b.id}">#${b.id}</a></td>
                            <td><c:out value="${b.name}"/></td>
                            <td><c:out value="${b.roomType}"/></td>
                            <td>${b.nights}</td>
                            <td>${b.guests}</td>
                            <td>${b.breakfast ? 'Yes' : 'No'}</td>
                            <td>${b.total}</td>
                            <td>${b.bookedAt}</td>
                        </tr>
                    </c:forEach>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
    <div class="actions">
        <a class="button" href="${pageContext.request.contextPath}/">Book a Room</a>
    </div>
</div>
</body>
</html>
