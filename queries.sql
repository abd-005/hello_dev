-- Query 1 · Booking history — 5 marks
-- Return the booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status for every booking. Include cancelled bookings and order by booking ID from lowest to highest.
-- Required columns: booking_id, attendee_name, event_id, event_title, tickets_booked, total_price, status
-- Use INNER JOIN across all three tables.
select
  b.id as booking_id,
  u.name as attendee_name,
  e.id as event_id,
  e.title as event_title,
  b.tickets_booked as tickets_booked,
  b.total_price as total_price,
  b.status as status
from
  bookings as b
  inner join events as e on b.event_id = e.id
  inner join users as u on b.attendee_id = u.id
order by
  booking_id asc;


-- Query 2 · Events with no booking history — 4 marks
-- Find events that have never received a booking. An event with only cancelled bookings still has booking history. Return the event ID, title, and category in ascending event ID order.
-- Required columns: event_id, title, category
-- Use NOT EXISTS.

select
  e.id as event_id, e.title as title, e.category as category
from
  events as e
  where not exists(select 1 
  from bookings b
  where b.event_id = e.id) 
order by
  event_id asc;




-- Query 3 · Available tech events — 3 marks
-- Find events in the tech category that have at least one available seat and start on or after 1 February 2027 at 09:00 in Dhaka (2027-02-01 09:00:00+06). Use this fixed cutoff even if you run the query on another day. Return the event ID, title, available seats, and price. Sort by start time, then event ID, both ascending.
-- Required columns: event_id, title, available_seats, price
-- Use WHERE, AND, and ORDER BY.

  
select e.id as event_id, e.title as title, e.available_seats as available_seats, e.price as price
from events as e
  where category = 'tech'
  and available_seats > 0 
  and date >= '2027-02-01 09:00:00+06'
order by date asc, event_id asc;

-- Query 4 · Ticket sales and revenue — 6 marks
-- Report only events with more than two confirmed bookings. For each qualifying event, show its ID, title, number of confirmed bookings, total tickets sold, and revenue from confirmed bookings. Keep events with the same title separate. Show the highest revenue first. If two events have the same revenue, show the smaller event ID first.
-- Required columns: event_id, title, confirmed_bookings, tickets_sold, revenue
-- Use WHERE, GROUP BY, HAVING, COUNT, and SUM.

-- event_id, title, confirmed_bookings, tickets_sold, revenue

select b.event_id, e.title as title, count(b.status) as confirmed_bookings, sum(b.tickets_booked) as tickets_sold, sum(b.total_price) as revenue 
  from bookings as b
inner join events as e on b.event_id = e.id 
where b.status = 'confirmed'
group by b.event_id, e.title
having count(b.status) > 2
order by revenue desc, event_id asc;
