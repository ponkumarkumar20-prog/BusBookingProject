CREATE DATABASE busbooking;
USE busbooking;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50) UNIQUE,
    password VARCHAR(50),
    role VARCHAR(10) DEFAULT 'USER'
);

CREATE TABLE buses (
    bus_id INT AUTO_INCREMENT PRIMARY KEY,
    bus_name VARCHAR(50),
    source VARCHAR(30),
    destination VARCHAR(30),
    fare INT
);

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    bus_id INT,
    passengers INT,
    seat_numbers VARCHAR(100),
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (bus_id) REFERENCES buses(bus_id)
);

SELECT u.name, b.seat_numbers
FROM users u
JOIN bookings b ON u.id = b.user_id;

INSERT INTO users (name,email,password,role)
VALUES ('ponkumar','ponkumar@gmail.com','admin123','ADMIN');

select*from buses;
select*from bookings;
DELETE FROM buses;
DELETE FROM bookings;
DELETE FROM buses WHERE bus_id = 1;

SET SQL_SAFE_UPDATES = 0;
SET FOREIGN_KEY_CHECKS = 0;