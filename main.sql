
DROP DATABASE IF EXISTS event_management;
CREATE DATABASE event_management;
USE event_management;


CREATE TABLE Venues (
    venue_id INT AUTO_INCREMENT PRIMARY KEY,
    venue_name VARCHAR(100) NOT NULL,
    location VARCHAR(150) NOT NULL,
    capacity INT NOT NULL
);

CREATE TABLE Organizers (
    organizer_id INT AUTO_INCREMENT PRIMARY KEY,
    organizer_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(20) UNIQUE
);

CREATE TABLE Events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    event_date DATE NOT NULL,
    venue_id INT,
    organizer_id INT,
    ticket_price DECIMAL(10, 2) NOT NULL,
    total_seats INT NOT NULL,
    available_seats INT NOT NULL,
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id) ON DELETE CASCADE,
    FOREIGN KEY (organizer_id) REFERENCES Organizers(organizer_id) ON DELETE CASCADE
);

CREATE TABLE Attendees (
    attendee_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(20) UNIQUE
);

CREATE TABLE Tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT,
    attendee_id INT,
    booking_date DATE NOT NULL,
    status ENUM('Confirmed', 'Cancelled', 'Pending') DEFAULT 'Pending',
    FOREIGN KEY (event_id) REFERENCES Events(event_id) ON DELETE CASCADE,
    FOREIGN KEY (attendee_id) REFERENCES Attendees(attendee_id) ON DELETE CASCADE,
   
    UNIQUE KEY unique_event_booking (event_id, attendee_id)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    ticket_id INT,
    amount_paid DECIMAL(10, 2) NOT NULL,
    payment_status ENUM('Success', 'Failed', 'Pending') DEFAULT 'Pending',
    payment_date DATETIME,
   
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id) ON DELETE CASCADE
);

INSERT INTO Venues (venue_name, location, capacity) VALUES
('Grand Convention Center', 'Mumbai', 500),
('Tech Park Auditorium', 'Bengaluru', 300),
('Royal Heritage Grounds', 'Ahmedabad', 1000),
('City Cultural Hall', 'Jamnagar', 200),
('Skyline Arena', 'Delhi', 800);

INSERT INTO Organizers (organizer_name, contact_email, phone_number) VALUES
('Apex Events', 'contact@apexevents.com', '9876543210'),
('Nova Productions', 'info@novaprod.in', '9876543211'),
('Starlight Media', 'hello@starlight.com', '9876543212'),
('Vanguard Live', 'team@vanguard.in', '9876543213');

INSERT INTO Events (event_name, event_date, venue_id, organizer_id, ticket_price, total_seats, available_seats) VALUES
('AI & Cloud Summit', '2026-12-20', 2, 1, 1500.00, 300, 40),     
('Winter Music Fest', '2026-12-25', 1, 1, 2500.00, 500, 200),   
('Startup Pitch Day', '2027-01-10', 3, 1, 500.00, 1000, 800),   
('Gujarati Folk Night', '2026-12-28', 4, 1, 300.00, 200, 150),  
('Cybersecurity Expo', '2027-02-15', 5, 2, 2000.00, 800, 0),     
('Art & Design Gala', '2027-03-05', 1, 3, 1200.00, 500, 500);    

INSERT INTO Attendees (name, email, phone_number) VALUES
('  Aarav Patel  ', 'aarav@example.com', '9123456780'),
('Priya Sharma', NULL, '9123456781'),
('  Rohan Verma', 'rohan@example.com', '9123456782'),
('Ananya Desai', 'ananya@example.com', '9123456783'),
('Kabir Mehta', NULL, '9123456784'),
('Sneha Nair', 'sneha@example.com', '9123456785'); 

INSERT INTO Tickets (event_id, attendee_id, booking_date, status) VALUES
(1, 1, CURDATE() - INTERVAL 2 DAY, 'Confirmed'),
(2, 1, CURDATE() - INTERVAL 1 DAY, 'Confirmed'), 
(1, 2, CURDATE() - INTERVAL 5 DAY, 'Confirmed'),
(2, 3, CURDATE() - INTERVAL 10 DAY, 'Pending'),
(3, 4, CURDATE() - INTERVAL 3 DAY, 'Confirmed'),
(5, 5, CURDATE() - INTERVAL 1 DAY, 'Cancelled');

INSERT INTO Payments (ticket_id, amount_paid, payment_status, payment_date) VALUES
(1, 1500.00, 'Success', NOW() - INTERVAL 2 DAY),
(2, 2500.00, 'Success', NOW() - INTERVAL 1 DAY),
(3, 1500.00, 'Success', NOW() - INTERVAL 5 DAY),
(4, 2500.00, 'Pending', NOW() - INTERVAL 10 DAY),
(5, 500.00, 'Failed', NOW() - INTERVAL 3 DAY);

INSERT INTO Events (event_name, event_date, venue_id, organizer_id, ticket_price, total_seats, available_seats)
VALUES ('Tech Hackathon', '2027-04-12', 2, 2, 800.00, 300, 300);

SELECT * FROM Events WHERE event_name LIKE '%Summit%';

UPDATE Tickets SET status = 'Confirmed' WHERE ticket_id = 4;

DELETE FROM Tickets WHERE ticket_id = 6;

SELECT e.event_name, e.event_date, v.venue_name, v.location
FROM Events e
JOIN Venues v ON e.venue_id = v.venue_id
WHERE v.location = 'Mumbai' AND e.event_date >= CURDATE();

SELECT e.event_name, SUM(p.amount_paid) AS total_revenue
FROM Events e
JOIN Tickets t ON e.event_id = t.event_id
JOIN Payments p ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
HAVING total_revenue > 0
ORDER BY total_revenue DESC
LIMIT 5;

SELECT DISTINCT a.attendee_id, a.name, t.booking_date
FROM Attendees a
JOIN Tickets t ON a.attendee_id = t.attendee_id
WHERE t.booking_date >= CURDATE() - INTERVAL 7 DAY;

SELECT event_name, event_date, total_seats, available_seats
FROM Events
WHERE MONTH(event_date) = 12 
  AND available_seats > (total_seats * 0.50);

SELECT DISTINCT a.attendee_id, a.name
FROM Attendees a
LEFT JOIN Tickets t ON a.attendee_id = t.attendee_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id
WHERE t.ticket_id IS NOT NULL 
   OR p.payment_status = 'Pending';

SELECT event_name, total_seats, available_seats
FROM Events
WHERE NOT available_seats = 0;

SELECT event_id, event_name, event_date
FROM Events
ORDER BY event_date ASC;

SELECT e.event_name, COUNT(t.attendee_id) AS attendee_count
FROM Events e
LEFT JOIN Tickets t ON e.event_id = t.event_id
GROUP BY e.event_id, e.event_name;

SELECT e.event_name, COALESCE(SUM(p.amount_paid), 0) AS total_revenue
FROM Events e
LEFT JOIN Tickets t ON e.event_id = t.event_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id AND p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name;

SELECT SUM(amount_paid) AS total_system_revenue
FROM Payments
WHERE payment_status = 'Success';

SELECT e.event_name, COUNT(t.ticket_id) AS total_attendees
FROM Events e
JOIN Tickets t ON e.event_id = t.event_id
GROUP BY e.event_id, e.event_name
ORDER BY total_attendees DESC
LIMIT 1;

SELECT 
    AVG(ticket_price) AS avg_ticket_price,
    MIN(ticket_price) AS min_ticket_price,
    MAX(ticket_price) AS max_ticket_price
FROM Events;

SELECT e.event_name, e.event_date, v.venue_name, v.location, v.capacity
FROM Events e
INNER JOIN Venues v ON e.venue_id = v.venue_id;

SELECT a.name, t.ticket_id, p.payment_status
FROM Attendees a
INNER JOIN Tickets t ON a.attendee_id = t.attendee_id
LEFT JOIN Payments p ON t.ticket_id = p.ticket_id
