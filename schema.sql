create table users (
  id serial primary key,
  name varchar(100) not null,
  email varchar(255) unique not null,
  password varchar(255) not null,
  role varchar(20) default 'attendee' not null check (role in ('attendee', 'organizer')),
  created_at timestamptz default now() not null,
  updated_at timestamptz default now() not null
);

create table events (
  id serial primary key,
  title varchar(150) not null,
  description text not null,
  category varchar(100) not null,
  date timestamptz not null,
  location varchar(255) not null,
  total_seats int not null check (total_seats > 0),
  available_seats int not null check (available_seats between 0 and total_seats),
  price decimal(10, 2) not null check (price >= 0),
  organizer_id int not null references users (id),
  created_at timestamptz default now() not null,
  updated_at timestamptz default now() not null
);

create table bookings (
  id serial primary key,
  event_id int not null references events (id),
  attendee_id int not null references users (id),
  tickets_booked int not null check (tickets_booked > 0),
  total_price decimal(10, 2) not null check (total_price >= 0),
  status varchar(20) default 'confirmed' not null check (status in ('confirmed', 'cancelled')),
  created_at timestamptz default now() not null,
  updated_at timestamptz default now() not null
);
