CREATE DATABASE ride_sharing_verify_20261216;
USE ride_sharing_verify_20261216;
SELECT DATABASE();


CREATE TABLE riders (
	rider_id INT AUTO_INCREMENT PRIMARY key,
	full_name VARCHAR(100) NOT null,
	email VARCHAR(100),
	phone VARCHAR(20)
	);
SHOW TABLES;


CREATE TABLE drivers (
	driver_id int AUTO_INCREMENT PRIMARY key,
	full_name VARCHAR(100) not null,
	phone VARCHAR(20),
	license_number VARCHAR(30) unique,
	vehicle_number VARCHAR(20) 
	);
CREATE TABLE routes (
	route_id int AUTO_INCREMENT PRIMARY key,
	pickup_location	VARCHAR(150) NOT null,
	destination	VARCHAR(150) NOT null,
	distance_km	DECIMAL(6,2) NOT null
	);
CREATE TABLE trips (
	trip_id	INT	AUTO_INCREMENT PRIMARY key,
	rider_id int NOT null,
	driver_id int NOT null,
	route_id int NOT null,
	trip_date DATETIME NOT null,
	status VARCHAR(20) NOT null
	);
ALTER TABLE trips
ADD FOREIGN KEY (rider_id)
REFERENCES riders(rider_id);
ALTER TABLE trips
ADD FOREIGN KEY (driver_id)
REFERENCES drivers(driver_id);
ALTER TABLE trips
ADD FOREIGN KEY (route_id)
REFERENCES routes(route_id);
SHOW CREATE TABLE trips;
CREATE TABLE payments (
	payment_id	INT	AUTO_INCREMENT PRIMARY key,
	trip_id	INT	NOT NULL unique,
	amount	DECIMAL(8,2)	NOT null,
	payment_method	VARCHAR(30)	NOT null,
	payment_status	VARCHAR(20)	NOT null,
	payment_date	DATETIME
	);
ALTER TABLE payments
ADD FOREIGN KEY (trip_id)
REFERENCES trips(trip_id);
SHOW TABLES;
SHOW CREATE TABLE payments;

INSERT INTO riders (rider_id, full_name, email, phone)
VALUES
(1, 'Taha Shuja', 'taha@example.com', '000000001'),
(2, 'Robby Von', 'robbyvon@example.com', '000000002'),
(3, 'Shafiq Rehman', 'shafiqr@example.com', '000000003'),
(10, 'Ben Carlos', 'ben@example.com', '000000004'),
(11, 'Zeynep', 'zeynep@example.com', '000000005');
SELECT * FROM riders;
-- DELETE FROM riders
-- WHERE rider_id IN (7, 8, 9);

INSERT INTO drivers
(full_name, phone, license_number, vehicle_number)
values
('Shayan Faheem', '000000010', 'LIC001', 'B-AB 100'),
('Waseem Aslam', '000000013', 'LIC002', 'B-CD 200'),
('Najran Saud', '000000022', 'LIC003', 'B-FG 400');
SELECT * FROM drivers;
INSERT INTO routes
(pickup_location, destination, distance_km)
values
	('Alexanderplatz', 'Potsdamer Platz', 3.00),
	('Biesdorf', 'EastGate mall', 4.20),
	('Zooloshiger', 'Alexanderplatz', 6.90),
	('Mitte', 'Potsdamer Platz', 4.10),
	('Tiergarten', 'Lichtenberg', 11);
SELECT * FROM routes;
INSERT INTO trips
(rider_id, driver_id, route_id, trip_date, status)
values
	(1, 2, 3, '2026-12-10 14:36:00', 'Completed'),
(2, 1, 4, '2026-12-11 09:23:21', 'Completed'),
(3, 3, 1, '2026-12-11 11:12:00', 'Pending'),
(10, 2, 5, '2026-12-12 16:45:00', 'Completed'),
(11, 1, 2, '2026-12-12 18:29:00', 'Completed'),
(1, 3, 4, '2026-12-13 10:00:05', 'Completed'),
(3, 2, 2, '2026-12-13 15:25:00', 'Completed'),
(10, 1, 3, '2026-12-14 12:43:00', 'Completed'),
(2, 3, 5, '2026-12-15 17:05:02', 'Cancelled'),
(11, 2, 1, '2026-12-17 19:57:00', 'Pending');
SELECT * FROM trips;
INSERT INTO payments
(trip_id, amount, payment_method, payment_status, payment_date)
values
	(1, 18.49, 'Revolut', 'Paid', '2026-12-10 15:00:00'),
	(2, 12.42, 'Cash', 'Paid', '2026-12-11 09:45:00'),
	(4, 27.50, 'PayPal', 'Paid', '2026-12-12 17:15:00'),
	(5, 14.20, 'Credit Card', 'Paid', '2026-12-12 18:50:00'),
	(6, 11.93, 'Cash', 'Paid', '2026-12-13 10:25:00'),
	(7, 12.78, 'PayPal', 'Paid', '2026-12-13 15:50:00'),
	(8, 21.09, 'Debit Card', 'Paid', '2026-12-14 13:10:00');
SELECT * FROM payments;
UPDATE routes
SET pickup_location = 'Zoologischer Garten'
WHERE route_id = 3;
SELECT * FROM routes;
SELECT COUNT(*) AS total_trips
FROM trips;

SELECT SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'Paid';

SELECT ROUND(AVG(amount), 2) AS average_payment
FROM payments;
SELECT status, COUNT(*) FROM trips GROUP BY status;
SELECT trips.trip_id, riders.full_name, trips.status
FROM trips
INNER JOIN riders
ON trips.rider_id = riders.rider_id;
SELECT trips.trip_id, trips.status, payments.amount
FROM trips
LEFT JOIN payments
ON trips.trip_id = payments.trip_id;
SHOW INDEX FROM trips;
CREATE INDEX idx_trip_date
ON trips(trip_date);
SHOW INDEX FROM trips;
EXPLAIN SELECT * FROM trips
WHERE trip_date >= '2026-12-13';
/*
INSERT INTO trips
(rider_id, driver_id, route_id, trip_date, status)
VALUES
(999, 1, 1, '2026-12-16 18:00:00', 'Pending');
INSERT INTO drivers
(full_name, phone, license_number, vehicle_number)
VALUES
('Test Driver', '000000099', 'LIC001', 'B-TEST 99');
INSERT INTO riders (full_name, email, phone)
VALUES (NULL, 'test@example.com', '000000099');
*/
SELECT 'Riders' AS table_name, COUNT(*) AS total FROM riders
UNION ALL
SELECT 'Drivers', COUNT(*) FROM drivers
UNION ALL
SELECT 'Routes', COUNT(*) FROM routes
UNION ALL
SELECT 'Trips', COUNT(*) FROM trips
UNION ALL
SELECT 'Payments', COUNT(*) FROM payments;
