# EventHive — Event Booking System

## Project Overview

EventHive is a PostgreSQL-based relational database system designed to manage events, users, and ticket bookings.

The system allows organizers to create events and attendees to book tickets. It also supports reporting on booking history, available events, ticket sales, and revenue.

This project demonstrates relational database design, primary and foreign keys, constraints, and fundamental SQL querying techniques.

---

## Design Considerations

- The database consists of three core tables: `users`, `events`, and `bookings`.
- Users can have either an attendee or organizer role.
- An organizer can create multiple events.
- An attendee can make multiple bookings.
- Each booking belongs to exactly one event and one attendee.
- Available seats must remain between zero and the total number of seats.
- Event prices and booking totals cannot be negative.
- Booking totals are stored separately to preserve the original booking price.
- Cancelled bookings remain in the database to preserve booking history.
- Events with identical titles are distinguished by their unique IDs.
- Passwords should be stored as hashes rather than plain text.
- Each table includes creation and update timestamps.

---

## Database Tables

### Users

Stores information about attendees and organizers.

**Attributes:**

- `id` — Primary Key
- `name` — Required
- `email` — Unique and required
- `password` — Required
- `role` — Attendee or organizer
- `created_at`
- `updated_at`

### Events

Stores information about events created by organizers.

**Attributes:**

- `id` — Primary Key
- `title` — Required
- `description` — Required
- `category` — Required
- `date` — Event start time
- `location` — Required
- `total_seats` — Greater than zero
- `available_seats` — Between zero and total seats
- `price` — Non-negative decimal
- `organizer_id` — Foreign Key referencing users
- `created_at`
- `updated_at`

### Bookings

Stores ticket bookings made by attendees.

**Attributes:**

- `id` — Primary Key
- `event_id` — Foreign Key referencing events
- `attendee_id` — Foreign Key referencing users
- `tickets_booked` — Greater than zero
- `total_price` — Non-negative booking total
- `status` — Confirmed or cancelled
- `created_at`
- `updated_at`

---

## Table Relationships

| Relationship | Cardinality | Description |
|---|---|---|
| Users → Events | 1:N | One organizer can create multiple events. |
| Users → Bookings | 1:N | One attendee can make multiple bookings. |
| Events → Bookings | 1:N | One event can receive multiple bookings. |

The bookings table acts as an associative entity between attendees and events, storing additional information such as ticket quantity, booking total, and status.

---

## Entity Relationship Diagram

[EventHive ERD — DrawSQL](https://drawsql.app/teams/md-abdul-ahad/diagrams/eventhive)

---

## SQL Query Explanations

### Query 1: Booking History

**Requirement:**

Return all bookings with attendee names, event details, ticket quantities, original booking totals, and statuses.

**Explanation:**

The bookings table is joined with users and events using INNER JOIN.

Both confirmed and cancelled bookings are included because the query does not filter by status.

Results are sorted by booking ID in ascending order.

### Query 2: Events with No Booking History

**Requirement:**

Find events that have never received any bookings.

**Explanation:**

A correlated NOT EXISTS subquery checks whether each event has a corresponding booking.

An event is returned only when no matching booking exists.

Events with cancelled bookings are excluded because they still have booking history.

### Query 3: Available Tech Events

**Requirement:**

Find tech events with available seats starting on or after February 1, 2027, at 09:00 Dhaka time.

**Explanation:**

The query applies three conditions using WHERE and AND:

- Category must be tech.
- Available seats must be greater than zero.
- Event start time must be on or after the fixed cutoff.

Results are sorted by event start time and then event ID, both in ascending order.

### Query 4: Ticket Sales and Revenue

**Requirement:**

Find events with more than two confirmed bookings and calculate their ticket sales and revenue.

**Explanation:**

WHERE filters confirmed bookings before grouping.

GROUP BY separates events using their unique IDs and titles.

COUNT calculates confirmed bookings, while SUM calculates total tickets sold and revenue.

HAVING filters out events with two or fewer confirmed bookings.

Results are sorted by revenue in descending order, followed by event ID in ascending order.

---

## Key Features

- Three-table relational database design.
- Primary and foreign key relationships.
- Booking price snapshot.
- Booking history preservation.
- INNER JOIN and NOT EXISTS.
- WHERE, GROUP BY, and HAVING.
- COUNT and SUM aggregation.
- Deterministic result ordering.

---

## Project Files

- `schema.sql` — Database table definitions and constraints.
- `queries.sql` — Four required SQL queries.
- `seed.sql` — Sample dataset.

---

## Viva Video

[Viva Recording](https://drive.google.com/drive/folders/1GI0PEw-N-laUBV3BlyKDMRVkH7Vm7XgY?usp=sharing)

---

## Conclusion

EventHive demonstrates how a relational database can model an event booking system and answer practical business questions through SQL joins, filtering, existence checks, and aggregate reports.