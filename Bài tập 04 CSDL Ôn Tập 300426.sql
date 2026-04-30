CREATE DATABASE CINE_MAGIC;
USE CINE_MAGIC;

CREATE TABLE movies (
	id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT CHECK(age_restriction IN (0, 13, 16, 18)) DEFAULT 0
);

CREATE TABLE rooms (
	id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    max_seats INT CHECK(max_seats > 0),
    status ENUM ('active', 'maintenance') DEFAULT 'active'
);

CREATE TABLE showtimes (
	id VARCHAR(10) PRIMARY KEY,
    movie_id VARCHAR(10),
    room_id VARCHAR(10),
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(18,2) CHECK(ticket_price >= 0),
    CONSTRAINT FK_movie_id FOREIGN KEY (movie_id) REFERENCES movies(id),
    CONSTRAINT FK_room_id FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings ( 
	id VARCHAR(10) PRIMARY KEY, 
    showtime_id VARCHAR(10), 
    customer_name VARCHAR(50), 
    phone VARCHAR(20), 
    booking_date DATETIME DEFAULT (CURRENT_TIMESTAMP),
    CONSTRAINT FK_showtime_id FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);
