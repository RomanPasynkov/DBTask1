BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER trg_tickets_before_insert';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4080 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP FUNCTION GetFlightDurationMinutes';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP PROCEDURE CancelTicket';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP PROCEDURE AddTicket';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW v_airline_sales_summary';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW v_ticket_details';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW v_flight_schedule';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE Tickets CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE Flights CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE Passengers CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE Airlines CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE Airports CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

CREATE TABLE Passengers (
    passenger_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50),
    last_name VARCHAR2(50),
    passport_number VARCHAR2(30) UNIQUE,
    phone VARCHAR2(30),
    email VARCHAR2(100)
);

CREATE TABLE Airlines (
    airline_id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    country VARCHAR2(100),
    code VARCHAR2(10) UNIQUE
);

CREATE TABLE Airports (
    airport_id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    city VARCHAR2(100),
    country VARCHAR2(100),
    iata_code VARCHAR2(10) UNIQUE
);

CREATE TABLE Flights (
    flight_id NUMBER PRIMARY KEY,
    airline_id NUMBER,
    departure_airport_id NUMBER,
    arrival_airport_id NUMBER,
    departure_time DATE,
    arrival_time DATE,
    price NUMBER(10, 2),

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

CREATE TABLE Tickets (
    ticket_id NUMBER PRIMARY KEY,
    passenger_id NUMBER,
    flight_id NUMBER,
    seat_number VARCHAR2(10),
    booking_date DATE,
    status VARCHAR2(30),

    CONSTRAINT fk_tickets_passenger
        FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),

    CONSTRAINT fk_tickets_flight
        FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),

    CONSTRAINT chk_tickets_status
        CHECK (status IN ('booked', 'paid', 'cancelled'))
);

INSERT INTO Passengers (passenger_id, first_name, last_name, passport_number, phone, email) VALUES
(1, 'Ivan', 'Petrov', 'RU451234567', '+7-921-345-67-10', 'ivan.petrov@example.com');

INSERT INTO Passengers VALUES
(2, 'Anna', 'Sokolova', 'RU401122334', '+7-916-225-14-88', 'anna.sokolova@example.com');

INSERT INTO Passengers VALUES
(3, 'Mikhail', 'Volkov', 'RU551987654', '+7-903-778-90-12', 'mikhail.volkov@example.com');

INSERT INTO Passengers VALUES
(4, 'Elena', 'Morozova', 'RU701234890', '+7-985-664-23-77', 'elena.morozova@example.com');

INSERT INTO Passengers VALUES
(5, 'Dmitry', 'Kuznetsov', 'RU631119876', '+7-911-503-42-18', 'dmitry.kuznetsov@example.com');

INSERT INTO Passengers VALUES
(6, 'Sofia', 'Lebedeva', 'RU521456789', '+7-926-118-55-04', 'sofia.lebedeva@example.com');

INSERT INTO Passengers VALUES
(7, 'Artem', 'Smirnov', 'RU741258963', '+7-999-214-80-31', 'artem.smirnov@example.com');

INSERT INTO Passengers VALUES
(8, 'Maria', 'Fedorova', 'RU381357924', '+7-910-732-46-29', 'maria.fedorova@example.com');

INSERT INTO Passengers VALUES
(9, 'Nikita', 'Orlov', 'RU601020304', '+7-929-601-12-45', 'nikita.orlov@example.com');

INSERT INTO Passengers VALUES
(10, 'Polina', 'Vasileva', 'RU491234321', '+7-915-346-17-91', 'polina.vasileva@example.com');


INSERT INTO Airlines VALUES (1, 'Aeroflot', 'Russia', 'SU');
INSERT INTO Airlines VALUES (2, 'S7 Airlines', 'Russia', 'S7');
INSERT INTO Airlines VALUES (3, 'Turkish Airlines', 'Turkey', 'TK');
INSERT INTO Airlines VALUES (4, 'Emirates', 'United Arab Emirates', 'EK');
INSERT INTO Airlines VALUES (5, 'Lufthansa', 'Germany', 'LH');


INSERT INTO Airports VALUES
(1, 'Sheremetyevo International Airport', 'Moscow', 'Russia', 'SVO');

INSERT INTO Airports VALUES
(2, 'Pulkovo Airport', 'Saint Petersburg', 'Russia', 'LED');

INSERT INTO Airports VALUES
(3, 'Sochi International Airport', 'Sochi', 'Russia', 'AER');

INSERT INTO Airports VALUES
(4, 'Kazan International Airport', 'Kazan', 'Russia', 'KZN');

INSERT INTO Airports VALUES
(5, 'Istanbul Airport', 'Istanbul', 'Turkey', 'IST');

INSERT INTO Airports VALUES
(6, 'Dubai International Airport', 'Dubai', 'United Arab Emirates', 'DXB');

INSERT INTO Airports VALUES
(7, 'Frankfurt Airport', 'Frankfurt', 'Germany', 'FRA');

INSERT INTO Airports VALUES
(8, 'Tolmachevo Airport', 'Novosibirsk', 'Russia', 'OVB');


INSERT INTO Flights VALUES
(1, 1, 1, 2, TO_DATE('2026-06-01 08:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-01 09:45:00', 'YYYY-MM-DD HH24:MI:SS'), 7800.00);

INSERT INTO Flights VALUES
(2, 2, 2, 3, TO_DATE('2026-06-02 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-02 16:05:00', 'YYYY-MM-DD HH24:MI:SS'), 14200.00);

INSERT INTO Flights VALUES
(3, 1, 1, 5, TO_DATE('2026-06-03 07:40:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-03 12:30:00', 'YYYY-MM-DD HH24:MI:SS'), 26500.00);

INSERT INTO Flights VALUES
(4, 3, 5, 7, TO_DATE('2026-06-04 14:10:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-04 16:25:00', 'YYYY-MM-DD HH24:MI:SS'), 21900.00);

INSERT INTO Flights VALUES
(5, 4, 6, 1, TO_DATE('2026-06-05 03:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-05 08:10:00', 'YYYY-MM-DD HH24:MI:SS'), 35100.00);

INSERT INTO Flights VALUES
(6, 5, 7, 1, TO_DATE('2026-06-06 10:50:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-06 15:10:00', 'YYYY-MM-DD HH24:MI:SS'), 33800.00);

INSERT INTO Flights VALUES
(7, 2, 1, 8, TO_DATE('2026-06-07 19:25:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-08 03:35:00', 'YYYY-MM-DD HH24:MI:SS'), 18800.00);

INSERT INTO Flights VALUES
(8, 1, 4, 1, TO_DATE('2026-06-08 06:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-08 08:25:00', 'YYYY-MM-DD HH24:MI:SS'), 6900.00);

INSERT INTO Flights VALUES
(9, 3, 1, 6, TO_DATE('2026-06-09 22:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-10 04:55:00', 'YYYY-MM-DD HH24:MI:SS'), 30100.00);

INSERT INTO Flights VALUES
(10, 4, 6, 5, TO_DATE('2026-06-10 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-10 17:45:00', 'YYYY-MM-DD HH24:MI:SS'), 24800.00);

INSERT INTO Flights VALUES
(11, 5, 7, 5, TO_DATE('2026-06-11 09:35:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-11 13:40:00', 'YYYY-MM-DD HH24:MI:SS'), 17600.00);

INSERT INTO Flights VALUES
(12, 2, 8, 4, TO_DATE('2026-06-12 15:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('2026-06-12 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 11900.00);


INSERT INTO Tickets VALUES
(1, 1, 1, '12A', TO_DATE('2026-05-10 09:20:00', 'YYYY-MM-DD HH24:MI:SS'), 'paid');

INSERT INTO Tickets VALUES
(2, 2, 1, '12B', TO_DATE('2026-05-10 10:05:00', 'YYYY-MM-DD HH24:MI:SS'), 'booked');

INSERT INTO Tickets VALUES
(3, 3, 2, '8C', TO_DATE('2026-05-11 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'paid');

INSERT INTO Tickets VALUES
(4, 4, 3, '21F', TO_DATE('2026-05-12 16:45:00', 'YYYY-MM-DD HH24:MI:SS'), 'paid');

INSERT INTO Tickets VALUES
(5, 5, 4, '5A', TO_DATE('2026-05-13 11:10:00', 'YYYY-MM-DD HH24:MI:SS'), 'cancelled');

INSERT INTO Tickets VALUES
(6, 6, 5, '18D', TO_DATE('2026-05-14 08:55:00', 'YYYY-MM-DD HH24:MI:SS'), 'booked');

INSERT INTO Tickets VALUES
(7, 7, 6, '3C', TO_DATE('2026-05-15 19:40:00', 'YYYY-MM-DD HH24:MI:SS'), 'paid');

INSERT INTO Tickets VALUES
(8, 8, 7, '14A', TO_DATE('2026-05-16 12:25:00', 'YYYY-MM-DD HH24:MI:SS'), 'paid');

INSERT INTO Tickets VALUES
(9, 9, 8, '9B', TO_DATE('2026-05-17 13:15:00', 'YYYY-MM-DD HH24:MI:SS'), 'booked');

INSERT INTO Tickets VALUES
(10, 10, 9, '22E', TO_DATE('2026-05-18 17:50:00', 'YYYY-MM-DD HH24:MI:SS'), 'paid');

INSERT INTO Tickets VALUES
(11, 1, 10, '6F', TO_DATE('2026-05-19 09:35:00', 'YYYY-MM-DD HH24:MI:SS'), 'cancelled');

INSERT INTO Tickets VALUES
(12, 3, 11, '10D', TO_DATE('2026-05-20 15:05:00', 'YYYY-MM-DD HH24:MI:SS'), 'booked');

INSERT INTO Tickets VALUES
(13, 6, 12, '2A', TO_DATE('2026-05-21 07:45:00', 'YYYY-MM-DD HH24:MI:SS'), 'paid');

INSERT INTO Tickets VALUES
(14, 8, 3, '22A', TO_DATE('2026-05-22 18:10:00', 'YYYY-MM-DD HH24:MI:SS'), 'paid');

INSERT INTO Tickets VALUES
(15, 2, 7, '16C', TO_DATE('2026-05-23 20:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'cancelled');

COMMIT;

CREATE OR REPLACE VIEW v_flight_schedule AS
SELECT
    f.flight_id,
    a.name AS airline_name,
    a.code AS airline_code,
    dep.iata_code AS departure_iata_code,
    dep.city AS departure_city,
    arr.iata_code AS arrival_iata_code,
    arr.city AS arrival_city,
    f.departure_time,
    f.arrival_time,
    ROUND((f.arrival_time - f.departure_time) * 24 * 60) AS duration_minutes,
    f.price
FROM Flights f
JOIN Airlines a 
    ON a.airline_id = f.airline_id
JOIN Airports dep 
    ON dep.airport_id = f.departure_airport_id
JOIN Airports arr 
    ON arr.airport_id = f.arrival_airport_id;


CREATE OR REPLACE VIEW v_ticket_details AS
SELECT
    t.ticket_id,
    p.first_name || ' ' || p.last_name AS passenger_name,
    p.passport_number,
    f.flight_id,
    a.code AS airline_code,
    dep.iata_code AS departure_iata_code,
    arr.iata_code AS arrival_iata_code,
    f.departure_time,
    f.arrival_time,
    t.seat_number,
    t.booking_date,
    t.status,
    f.price
FROM Tickets t
JOIN Passengers p 
    ON p.passenger_id = t.passenger_id
JOIN Flights f 
    ON f.flight_id = t.flight_id
JOIN Airlines a 
    ON a.airline_id = f.airline_id
JOIN Airports dep 
    ON dep.airport_id = f.departure_airport_id
JOIN Airports arr 
    ON arr.airport_id = f.arrival_airport_id;


CREATE OR REPLACE VIEW v_airline_sales_summary AS
SELECT
    a.airline_id,
    a.name AS airline_name,
    a.code AS airline_code,
    COUNT(t.ticket_id) AS sold_or_booked_tickets,
    NVL(SUM(CASE WHEN t.status = 'paid' THEN f.price ELSE 0 END), 0) AS paid_revenue
FROM Airlines a
LEFT JOIN Flights f 
    ON f.airline_id = a.airline_id
LEFT JOIN Tickets t
    ON t.flight_id = f.flight_id
    AND t.status IN ('booked', 'paid')
GROUP BY a.airline_id, a.name, a.code;

CREATE OR REPLACE PROCEDURE AddTicket (
    p_ticket_id IN NUMBER,
    p_passenger_id IN NUMBER,
    p_flight_id IN NUMBER,
    p_seat_number IN VARCHAR2,
    p_status IN VARCHAR2
)
AS
BEGIN
    INSERT INTO Tickets (
        ticket_id,
        passenger_id,
        flight_id,
        seat_number,
        booking_date,
        status
    ) VALUES (
        p_ticket_id,
        p_passenger_id,
        p_flight_id,
        p_seat_number,
        SYSDATE,
        p_status
    );

    COMMIT;
END;
/

CREATE OR REPLACE PROCEDURE CancelTicket (
    p_ticket_id IN NUMBER
)
AS
BEGIN
    UPDATE Tickets
    SET status = 'cancelled'
    WHERE ticket_id = p_ticket_id;

    COMMIT;
END;
/

CREATE OR REPLACE FUNCTION GetFlightDurationMinutes (
    p_flight_id IN NUMBER
)
RETURN NUMBER
AS
    v_duration_minutes NUMBER;
BEGIN
    SELECT ROUND((arrival_time - departure_time) * 24 * 60)
    INTO v_duration_minutes
    FROM Flights
    WHERE flight_id = p_flight_id;

    RETURN v_duration_minutes;
END;
/

CREATE OR REPLACE TRIGGER trg_tickets_before_insert
BEFORE INSERT ON Tickets
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    IF :NEW.booking_date IS NULL THEN
        :NEW.booking_date := SYSDATE;
    END IF;

    IF :NEW.status IS NULL THEN
        :NEW.status := 'booked';
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM Tickets t
    WHERE t.flight_id = :NEW.flight_id
      AND t.seat_number = :NEW.seat_number
      AND t.status IN ('booked', 'paid')
      AND :NEW.status IN ('booked', 'paid');

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Seat is already booked or paid for this flight'
        );
    END IF;
END;
/

SELECT * FROM Passengers;
SELECT * FROM Airlines;
SELECT * FROM Airports;
SELECT * FROM Flights;
SELECT * FROM Tickets;

SELECT * FROM v_flight_schedule;
SELECT * FROM v_ticket_details;
SELECT * FROM v_airline_sales_summary;

SELECT GetFlightDurationMinutes(1) AS duration_minutes
FROM dual;

BEGIN
    AddTicket(16, 4, 1, '15C', 'booked');
END;
/

BEGIN
    CancelTicket(16);
END;
/
