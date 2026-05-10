CREATE TABLE IF NOT EXISTS Passengers (
    passenger_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    passport_number VARCHAR(30) UNIQUE,
    phone VARCHAR(30),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Airlines (
    airline_id INT PRIMARY KEY,
    name VARCHAR(100),
    country VARCHAR(100),
    code VARCHAR(10) UNIQUE
);

CREATE TABLE IF NOT EXISTS Airports (
    airport_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100),
    country VARCHAR(100),
    iata_code VARCHAR(10) UNIQUE
);

CREATE TABLE IF NOT EXISTS Flights (
    flight_id INT PRIMARY KEY,
    airline_id INT,
    departure_airport_id INT,
    arrival_airport_id INT,
    departure_time DATETIME,
    arrival_time DATETIME,
    price DECIMAL(10, 2),
    CONSTRAINT fk_flights_airline
        FOREIGN KEY (airline_id) REFERENCES Airlines(airline_id),
    CONSTRAINT fk_flights_departure_airport
        FOREIGN KEY (departure_airport_id) REFERENCES Airports(airport_id),
    CONSTRAINT fk_flights_arrival_airport
        FOREIGN KEY (arrival_airport_id) REFERENCES Airports(airport_id),
    CONSTRAINT chk_flights_price
        CHECK (price >= 0),
    CONSTRAINT chk_flights_time
        CHECK (arrival_time > departure_time)
);

CREATE TABLE IF NOT EXISTS Tickets (
    ticket_id INT PRIMARY KEY,
    passenger_id INT,
    flight_id INT,
    seat_number VARCHAR(10),
    booking_date DATETIME,
    status VARCHAR(30),
    CONSTRAINT fk_tickets_passenger
        FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    CONSTRAINT fk_tickets_flight
        FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
    CONSTRAINT chk_tickets_status
        CHECK (status IN ('booked', 'paid', 'cancelled'))
);
