# Smart Event Management System

## Project Title
Smart Event Management System using MySQL

## Objective
Develop a Smart Event Management System using MySQL. It helps event organizers manage events, venues, organizers, attendees, ticket bookings and payments.

## Software Required
- MySQL 8.0
- MySQL Workbench (or another MySQL editor)

## Database Name
`smart_event_management`

## Database Tables

1. **Events** – Stores event details, date, venue, organizer, ticket price and seats.
2. **Venues** – Stores venue name, location and capacity.
3. **Organizers** – Stores organizer name and contact details.
4. **Attendees** – Stores attendee name and contact details.
5. **Tickets** – Stores event bookings and booking status.
6. **Payments** – Stores payment amount, status and date.

## Relationships

- Events.venue_id references Venues.venue_id.
- Events.organizer_id references Organizers.organizer_id.
- Tickets.event_id references Events.event_id.
- Tickets.attendee_id references Attendees.attendee_id.
- Payments.ticket_id references Tickets.ticket_id.
- A UNIQUE constraint on (event_id, attendee_id) prevents the same attendee from booking the same event more than once.

## How to Run

1. Open MySQL Workbench.
2. Open the file `event_management.sql`.
3. Execute the complete SQL script.
4. The database and six tables will be created and sample records will be inserted.
5. Run the SELECT queries to see the results.

## Project Structure

```text

|-- main.sql
|-- output.txt
|-- README.md
```

## SQL Concepts Covered

1. CRUD Operations
2. WHERE, HAVING and LIMIT
3. AND, OR and NOT operators
4. ORDER BY and GROUP BY
5. SUM, AVG, MAX, MIN and COUNT
6. Primary Keys and Foreign Keys
7. INNER JOIN, LEFT JOIN, RIGHT JOIN and FULL OUTER JOIN equivalent
8. Subqueries
9. Date and Time Functions
10. String Manipulation Functions
11. Window Functions
12. CASE Expressions

## Author

**Bhargav**


















  
