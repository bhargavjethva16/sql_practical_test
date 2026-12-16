Event Management System

A MySQL-based Event Management System designed to manage events, venues, organizers, attendees, ticket bookings, and payment transactions efficiently.

Table of Contents
Project Overview
Technologies Used
Database Information
Database Schema
Features
SQL Concepts Implemented
Queries Implemented
Sample Data
Installation and Setup
Future Enhancements
Learning Outcomes
Conclusion
Project Overview

The Event Management System is a relational database project developed using MySQL. It provides a structured way to store, organize, and manage event-related information.

The database maintains information about event venues, organizers, events, attendees, ticket bookings, and payments.

It also supports various database operations, including inserting, updating, deleting, retrieving, and analyzing records using SQL queries.

The primary objective of this project is to demonstrate practical implementation of Database Management System (DBMS) concepts.

Technologies Used
Technology	Description
MySQL	Relational Database Management System
SQL	Database query and management language
MySQL Workbench	Database development and execution environment
Database Information
Property	Details
Database Name	event_management
Database Type	Relational Database
DBMS	MySQL
Number of Tables	6
Project Domain	Event Management
Primary Language	SQL
Database Schema

The database consists of six interconnected tables.

1. Venues

Stores information about event venues.

Column	Data Type	Description
venue_id	INT	Primary Key
venue_name	VARCHAR(100)	Name of the venue
location	VARCHAR(150)	Venue location
capacity	INT	Maximum seating capacity
2. Organizers

Stores information about event organizers.

Column	Data Type	Description
organizer_id	INT	Primary Key
organizer_name	VARCHAR(100)	Organizer name
contact_email	VARCHAR(100)	Unique email address
phone_number	VARCHAR(20)	Unique phone number
3. Events

Stores event details, ticket pricing, and seat availability.

Column	Data Type	Description
event_id	INT	Primary Key
event_name	VARCHAR(100)	Event name
event_date	DATE	Event date
venue_id	INT	Foreign Key
organizer_id	INT	Foreign Key
ticket_price	DECIMAL(10,2)	Ticket price
total_seats	INT	Total seating capacity
available_seats	INT	Available seats
4. Attendees

Stores attendee information.

Column	Data Type	Description
attendee_id	INT	Primary Key
name	VARCHAR(100)	Attendee name
email	VARCHAR(100)	Unique email address
phone_number	VARCHAR(20)	Unique phone number
5. Tickets

Stores ticket booking information.

Column	Data Type	Description
ticket_id	INT	Primary Key
event_id	INT	Foreign Key
attendee_id	INT	Foreign Key
booking_date	DATE	Date of booking
status	ENUM	Booking status

Ticket Status:

Confirmed
Cancelled
Pending
6. Payments

Stores payment transaction details.

Column	Data Type	Description
payment_id	INT	Primary Key
ticket_id	INT	Foreign Key
amount_paid	DECIMAL(10,2)	Payment amount
payment_status	ENUM	Payment status
payment_date	DATETIME	Transaction date and time

Payment Status:

Success
Failed
Pending
Database Relationships

The database uses primary keys and foreign keys to establish relationships between tables.

text
Venues
   |
   | 1 : Many
   |
Events
   |
   | 1 : Many
   |
Tickets
   |
   | 1 : Many
   |
Payments


Organizers
   |
   | 1 : Many
   |
Events


Attendees
   |
   | 1 : Many
   |
Tickets

Relationship Details
One venue can host multiple events.
One organizer can organize multiple events.
One event can have multiple ticket bookings.
One attendee can book tickets for multiple events.
One ticket can have multiple payment records.
Constraints Used
PRIMARY KEY: Uniquely identifies each record.
FOREIGN KEY: Establishes relationships between tables.
UNIQUE: Prevents duplicate values.
NOT NULL: Ensures mandatory fields contain values.
AUTO_INCREMENT: Automatically generates unique IDs.
ENUM: Restricts values to predefined options.
ON DELETE CASCADE: Automatically deletes dependent records when a referenced record is deleted.
Features
1. Venue Management
Store venue names and locations.
Maintain seating capacity.
Associate venues with events.
2. Organizer Management
Maintain organizer details.
Store unique email addresses.
Store unique phone numbers.
3. Event Management
Create and manage events.
Maintain event dates and ticket prices.
Track total and available seats.
Associate events with venues and organizers.
4. Attendee Management
Store attendee details.
Maintain unique email addresses and phone numbers.
Support optional email addresses.
5. Ticket Booking Management
Create ticket booking records.
Maintain booking dates.
Track confirmed, cancelled, and pending bookings.
Prevent duplicate bookings for the same event and attendee.
6. Payment Management
Store payment transaction details.
Track successful, failed, and pending payments.
Calculate event-wise revenue.
Calculate total system revenue.
SQL Concepts Implemented

This project demonstrates the following SQL concepts:

Category	SQL Commands / Functions
DDL	CREATE, DROP
DML	INSERT, UPDATE, DELETE
DQL	SELECT
Filtering	WHERE, LIKE
Sorting	ORDER BY
Grouping	GROUP BY, HAVING
Limiting	LIMIT
Joins	INNER JOIN, LEFT JOIN
Aggregate Functions	SUM(), COUNT(), AVG(), MIN(), MAX()
Conditional Functions	COALESCE()
Date Functions	CURDATE(), NOW(), MONTH()
Date Operations	INTERVAL
Constraints	PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL
Other Operations	DISTINCT, ENUM, AUTO_INCREMENT
Queries Implemented

The project includes the following SQL queries for data retrieval and analysis.

No.	Query Description	SQL Concepts
1	Search events by event name	LIKE, WHERE
2	Update ticket booking status	UPDATE
3	Delete ticket booking records	DELETE
4	Retrieve upcoming events in Mumbai	INNER JOIN, WHERE
5	Find the top five events by successful revenue	JOIN, SUM(), GROUP BY, HAVING
6	Find attendees who booked tickets within the last seven days	JOIN, INTERVAL
7	Find December events with more than 50% seats available	MONTH(), WHERE
8	Retrieve attendees with bookings or pending payments	LEFT JOIN, DISTINCT
9	Find events with available seats	WHERE
10	Display events by ascending event date	ORDER BY
11	Count attendees for each event	COUNT(), GROUP BY
12	Calculate successful revenue for each event	LEFT JOIN, SUM(), COALESCE()
13	Calculate total system revenue	SUM()
14	Find the event with the highest number of ticket bookings	COUNT(), GROUP BY, ORDER BY, LIMIT
15	Calculate average, minimum, and maximum ticket prices	AVG(), MIN(), MAX()
16	Retrieve event and venue details	INNER JOIN
17	Retrieve attendee, ticket, and payment information	INNER JOIN, LEFT JOIN
Sample Data

The project includes sample records for testing and executing SQL queries.

Table	Initial Records
Venues	5
Organizers	4
Events	6
Attendees	6
Tickets	6
Payments	5

An additional event named Tech Hackathon is inserted after the initial data insertion.

The sample records include different ticket and payment statuses to demonstrate various database scenarios.

Installation and Setup

Follow the steps below to run the project on your local system.

Prerequisites
MySQL Server
MySQL Workbench or any MySQL-compatible SQL editor
Step 1: Clone the Repository
bash
git clone <repository-url>

Step 2: Navigate to the Project Directory
bash
cd Event-Management-System

Step 3: Open MySQL Workbench

Launch MySQL Workbench and establish a connection to your MySQL server.

Step 4: Execute the SQL Script
Open a new SQL query tab.
Copy the complete SQL script.
Paste it into the SQL editor.
Execute the script.

The script automatically creates the database, creates all six tables, inserts sample records, performs update and delete operations, and executes the required queries.

Step 5: Verify Database Creation

Execute the following commands:

sql
USE event_management;

SHOW TABLES;

Step 6: View Table Records
sql
SELECT * FROM Venues;

SELECT * FROM Organizers;

SELECT * FROM Events;

SELECT * FROM Attendees;

SELECT * FROM Tickets;

SELECT * FROM Payments;

Future Enhancements

The project can be extended with additional functionality:

Automatic seat availability updates after successful bookings.
Payment refund and transaction history management.
Multiple ticket categories and pricing plans.
Event cancellation and rescheduling.
Stored procedures for ticket booking.
Triggers for automatic seat management.
Views for revenue and booking reports.
User authentication and role-based access control.
Integration with a frontend application.
Learning Outcomes

By completing this project, the following concepts can be understood and practiced:

Designing relational database schemas.
Creating tables with appropriate constraints.
Establishing relationships using primary and foreign keys.
Performing CRUD operations.
Retrieving records using different filtering conditions.
Combining multiple tables using SQL joins.
Applying aggregate functions for data analysis.
Performing date-based calculations.
Analyzing event bookings and payment revenue.
Understanding referential integrity and cascading deletion.
Conclusion

The Event Management System demonstrates the practical application of MySQL in managing event-related information through a relational database.

It covers database creation, table relationships, constraints, data manipulation, joins, aggregate functions, and analytical queries.

This project provides a strong foundation in SQL and DBMS concepts and can be further developed into a complete event management application.

Project Information
Property	Details
Project Name	Event Management System
Domain	Event Management
Database	MySQL
Language	SQL
Project Type	DBMS Mini Project
Number of Tables	6

End of README