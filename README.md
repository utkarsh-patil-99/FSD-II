# Hotel Room Booking

A simple Spring Boot + JSP web app for booking hotel rooms.

| Part | File |
|---|---|
| Main class (`@SpringBootApplication`) | `src/main/java/com/hotel/HotelApplication.java` |
| Controller (`@Controller`, `@GetMapping`) | `src/main/java/com/hotel/controller/BookingController.java` |
| Database connection (JDBC) | `src/main/java/com/hotel/db/DBConn.java` |
| SQL queries | `src/main/java/com/hotel/dao/BookingDao.java` |
| Booking details + price calculation | `src/main/java/com/hotel/model/Booking.java` |
| Pages (JSP + JSTL) | `src/main/webapp/WEB-INF/views/` |
| Styles (incl. kinetic text) | `src/main/resources/static/style.css` |

Pricing: Standard Rs 1500, Deluxe Rs 2500, Suite Rs 4000 per night; breakfast Rs 200 per guest per night; GST 12%.
Limits: 1-30 nights, 1-4 guests, 10-digit mobile.

## Run

1. Start MySQL and run `src/main/resources/schema.sql` once (creates the `hotel` database and the `booking` table).
2. Put your MySQL username and password in `DBConn.java`.
3. Run `HotelApplication` from IntelliJ (`http://localhost:8080/`), or deploy with SmartTomcat
   (`http://localhost:8080/MyProject/`).

Pages: `/` (book), `/confirmation?id=1` (confirmation), `/bookings` (all bookings).
"# FSD-II" 
"# FSD-II" 
