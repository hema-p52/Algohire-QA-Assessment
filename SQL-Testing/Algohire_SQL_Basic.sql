-- Algohire QA Assessment - Part 5: Basic SQL Data Verification
-- Database: PostgreSQL (run in dbfiddle.uk with PostgreSQL selected)
-- This file includes the supplied sample data, four required queries, and three simple data checks.

-- Algohire QA Assessment - Part 5: SQL Data Verification
-- Database: PostgreSQL
-- Reference "now": 2026-03-01 00:00 (do not use CURRENT_DATE for assessment logic)
-- Run this entire file in dbfiddle.uk or dbfiddle.com using PostgreSQL.

-- ============================================================
-- A. CREATE TABLES AND LOAD THE GIVEN TEST DATA
-- ============================================================

CREATE TABLE rooms (
    id INT PRIMARY KEY,
    room_number TEXT,
    room_type TEXT,
    beds INT,
    price_per_night INT,
    accessible BOOLEAN
);

CREATE TABLE guests (
    id INT PRIMARY KEY,
    firstname TEXT,
    lastname TEXT,
    email TEXT,
    phone TEXT,
    created_at DATE
);

CREATE TABLE bookings (
    id INT PRIMARY KEY,
    room_id INT,
    guest_id INT,
    checkin DATE,
    checkout DATE,
    totalprice INT,
    depositpaid BOOLEAN,
    status TEXT,
    created_at TIMESTAMP
);

CREATE TABLE payments (
    id INT PRIMARY KEY,
    booking_id INT,
    amount INT,
    kind TEXT,
    status TEXT,
    paid_at TIMESTAMP
);

CREATE TABLE messages (
    id INT PRIMARY KEY,
    guest_id INT,
    subject TEXT,
    created_at TIMESTAMP,
    is_read BOOLEAN
);

INSERT INTO rooms VALUES
(1,'101','Single',1,2500,FALSE),
(2,'102','Double',2,4000,TRUE),
(3,'103','Twin',2,3800,FALSE),
(4,'201','Family',4,6500,TRUE),
(5,'202','Suite',2,NULL,FALSE),
(6,'101','Double',2,4000,FALSE),
(7,'203','Single',1,0,FALSE);

INSERT INTO guests VALUES
(1,'Rahul','Verma','rahul.verma@example.com','9800000001','2026-01-04'),
(2,'Meera','Nair','meera.nair@example.com','9800000002','2026-01-09'),
(3,'Arjun','Mehta','arjun.mehta@example.com',NULL,'2026-01-15'),
(4,'Rahul','Verma','Rahul.Verma@example.com','9800000001','2026-01-20'),
(5,'Fatima','Khan','fatima.khanexample.com','9800000005','2026-02-01'),
(6,'Daniel','Joseph','daniel.joseph@example.com','9800000006','2026-02-11'),
(7,'Priya','Iyer','priya.iyer@example.com','9800000007','2026-02-14'),
(8,'Sameer','Ali','sameer.ali@example.com','9800000008','2026-02-25');

INSERT INTO bookings VALUES
(1,1,1,'2026-03-10','2026-03-14',10000,TRUE,'confirmed','2026-02-01 10:00'),
(2,1,2,'2026-03-12','2026-03-15',7500,TRUE,'confirmed','2026-02-03 11:30'),
(3,2,3,'2026-03-05','2026-03-03',8000,FALSE,'confirmed','2026-02-04 09:15'),
(4,3,4,'2026-03-20','2026-03-20',3800,FALSE,'confirmed','2026-02-06 16:00'),
(5,4,6,'2026-02-10','2026-02-13',19500,TRUE,'confirmed','2026-02-20 12:00'),
(6,9,7,'2026-03-08','2026-03-09',2500,TRUE,'confirmed','2026-02-15 08:45'),
(7,2,42,'2026-03-18','2026-03-21',12000,TRUE,'confirmed','2026-02-16 14:20'),
(8,4,2,'2026-03-25','2026-03-28',21000,TRUE,'Confirmed','2026-02-18 19:05'),
(9,3,8,'2026-03-12','2026-03-14',7600,TRUE,'cancelled','2026-02-22 07:40'),
(10,2,1,'2026-04-02','2026-04-04',8000,FALSE,'confirmed','2026-02-26 21:10'),
(11,6,6,'2026-03-12','2026-03-13',4000,TRUE,'confirmed','2026-02-27 10:00');

INSERT INTO payments VALUES
(1,1,10000,'charge','captured','2026-02-01 10:02'),
(2,2,7500,'charge','captured','2026-02-03 11:31'),
(3,2,7500,'charge','captured','2026-02-03 11:31'),
(4,5,19500,'charge','captured','2026-02-20 12:01'),
(5,8,25000,'charge','captured','2026-02-18 19:06'),
(6,9,7600,'charge','captured','2026-02-22 07:41'),
(7,15,4000,'charge','captured','2026-02-24 13:00'),
(8,11,4000,'charge','failed','2026-02-27 10:01'),
(9,6,2500,'charge','captured','2026-02-15 08:40');

INSERT INTO messages VALUES
(1,2,'Late check-in','2026-02-03 12:00',TRUE),
(2,1,'Parking','2026-02-02 09:00',FALSE),
(3,99,'Refund request','2026-02-23 18:30',FALSE),
(4,8,'Cancellation','2026-02-22 07:45',TRUE);


-- ============================================================
-- B. FOUR REQUIRED QUERIES
-- ============================================================

-- Q1. Show every room, confirmed booking count, and booked value (including rooms with zero bookings).
SELECT
    r.id,
    r.room_number,
    COUNT(b.id) FILTER (WHERE LOWER(b.status) = 'confirmed') AS confirmed_booking_count,
    COALESCE(SUM(b.totalprice) FILTER (WHERE LOWER(b.status) = 'confirmed'), 0) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b ON b.room_id = r.id
GROUP BY r.id, r.room_number
ORDER BY r.id;

-- Q2. Find guests who have more than one booking (GROUP BY + HAVING).
SELECT
    g.id,
    g.firstname,
    g.lastname,
    COUNT(b.id) AS booking_count
FROM guests g
JOIN bookings b ON b.guest_id = g.id
GROUP BY g.id, g.firstname, g.lastname
HAVING COUNT(b.id) > 1
ORDER BY g.id;

-- Q3. Find rooms free from March 12 to the morning of March 14, 2026.
-- Checkout on March 12 means the room is free that day.
SELECT
    r.id,
    r.room_number,
    r.room_type
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.id
      AND LOWER(b.status) <> 'cancelled'
      AND b.checkin < DATE '2026-03-14'
      AND b.checkout > DATE '2026-03-12'
      AND b.checkin < b.checkout
)
ORDER BY r.id;

-- Q4. Count booked nights per room during March 2026.
SELECT
    r.id,
    r.room_number,
    COALESCE(SUM(
        GREATEST(
            0,
            LEAST(b.checkout, DATE '2026-04-01')
            - GREATEST(b.checkin, DATE '2026-03-01')
        )
    ), 0) AS march_nights_booked
FROM rooms r
LEFT JOIN bookings b
    ON b.room_id = r.id
   AND LOWER(b.status) <> 'cancelled'
   AND b.checkin < b.checkout
   AND b.checkin < DATE '2026-04-01'
   AND b.checkout > DATE '2026-03-01'
GROUP BY r.id, r.room_number
ORDER BY r.id;

-- ============================================================
-- C. THREE BASIC DATA-QUALITY CHECKS
-- ============================================================

-- 1. Duplicate room numbers. Expected: room_number 101 appears twice (room IDs 1 and 6).
SELECT room_number, COUNT(*) AS count
FROM rooms
GROUP BY room_number
HAVING COUNT(*) > 1;

-- 2. Missing or zero room prices. Expected: room 202 has NULL; room 203 has 0.
SELECT id, room_number, price_per_night
FROM rooms
WHERE price_per_night IS NULL OR price_per_night <= 0;

-- 3. Invalid booking dates (checkout must be after check-in).
-- Expected: booking 3 (checkout before check-in) and booking 4 (same-day stay).
SELECT id, room_id, checkin, checkout
FROM bookings
WHERE checkout <= checkin;

-- ============================================================
-- D. TWO API COMPARISON NOTES 
-- ============================================================
-- The SQL tables are assessment sample data; they are not confirmed to be the live API database.
-- Compare these two data issues with your Postman tests only if your API requests cover them:
-- 1. Invalid date range: SQL booking 3 has checkout before check-in. Record the actual API status/body
--    from your Postman request; do not assume the API rejects it.
-- 2. Same-day date range: SQL booking 4 has identical check-in and checkout. Record the actual API
--    status/body from Postman; do not assume the API rejects it.
-- Note: Restful Booker booking requests do not expose the SQL room_id, guest_id, payments, or messages tables.

-- ============================================================
-- E. MOST SERIOUS DATA ISSUE: OVERLAPPING CONFIRMED BOOKINGS
-- ============================================================
-- Expected finding: room ID 1 has booking 1 (March 10-14) and booking 2 (March 12-15).
-- Both are confirmed and overlap on March 12 and March 13: this can cause a double booking.
SELECT b1.room_id, b1.id AS booking_1, b2.id AS booking_2,
       b1.checkin AS booking_1_checkin, b1.checkout AS booking_1_checkout,
       b2.checkin AS booking_2_checkin, b2.checkout AS booking_2_checkout
FROM bookings b1
JOIN bookings b2
  ON b1.room_id = b2.room_id
 AND b1.id < b2.id
 AND b1.checkin < b2.checkout
 AND b2.checkin < b1.checkout
WHERE LOWER(b1.status) = 'confirmed'
  AND LOWER(b2.status) = 'confirmed'
  AND b1.checkin < b1.checkout
  AND b2.checkin < b2.checkout;

