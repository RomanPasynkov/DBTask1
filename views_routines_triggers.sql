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
    TIMESTAMPDIFF(MINUTE, f.departure_time, f.arrival_time) AS duration_minutes,
    f.price
FROM Flights f
JOIN Airlines a ON a.airline_id = f.airline_id
JOIN Airports dep ON dep.airport_id = f.departure_airport_id
JOIN Airports arr ON arr.airport_id = f.arrival_airport_id;

CREATE OR REPLACE VIEW v_ticket_details AS
SELECT
    t.ticket_id,
    CONCAT(p.first_name, ' ', p.last_name) AS passenger_name,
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
JOIN Passengers p ON p.passenger_id = t.passenger_id
JOIN Flights f ON f.flight_id = t.flight_id
JOIN Airlines a ON a.airline_id = f.airline_id
JOIN Airports dep ON dep.airport_id = f.departure_airport_id
JOIN Airports arr ON arr.airport_id = f.arrival_airport_id;

CREATE OR REPLACE VIEW v_airline_sales_summary AS
SELECT
    a.airline_id,
    a.name AS airline_name,
    a.code AS airline_code,
    COUNT(t.ticket_id) AS sold_or_booked_tickets,
    COALESCE(SUM(CASE WHEN t.status = 'paid' THEN f.price ELSE 0 END), 0) AS paid_revenue
FROM Airlines a
LEFT JOIN Flights f ON f.airline_id = a.airline_id
LEFT JOIN Tickets t
    ON t.flight_id = f.flight_id
    AND t.status IN ('booked', 'paid')
GROUP BY a.airline_id, a.name, a.code;

DROP PROCEDURE IF EXISTS AddTicket;
DROP PROCEDURE IF EXISTS CancelTicket;
DROP FUNCTION IF EXISTS GetFlightDurationMinutes;
DROP TRIGGER IF EXISTS trg_tickets_before_insert;

DELIMITER //

CREATE PROCEDURE AddTicket(
    IN p_ticket_id INT,
    IN p_passenger_id INT,
    IN p_flight_id INT,
    IN p_seat_number VARCHAR(10),
    IN p_status VARCHAR(30)
)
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
        NOW(),
        p_status
    );
END//

CREATE PROCEDURE CancelTicket(
    IN p_ticket_id INT
)
BEGIN
    UPDATE Tickets
    SET status = 'cancelled'
    WHERE ticket_id = p_ticket_id;
END//

CREATE FUNCTION GetFlightDurationMinutes(p_flight_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_duration_minutes INT;

    SELECT TIMESTAMPDIFF(MINUTE, departure_time, arrival_time)
    INTO v_duration_minutes
    FROM Flights
    WHERE flight_id = p_flight_id;

    RETURN v_duration_minutes;
END//

CREATE TRIGGER trg_tickets_before_insert
BEFORE INSERT ON Tickets
FOR EACH ROW
BEGIN
    IF NEW.booking_date IS NULL THEN
        SET NEW.booking_date = NOW();
    END IF;

    IF NEW.status IS NULL THEN
        SET NEW.status = 'booked';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM Tickets t
        WHERE t.flight_id = NEW.flight_id
          AND t.seat_number = NEW.seat_number
          AND t.status IN ('booked', 'paid')
          AND NEW.status IN ('booked', 'paid')
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Seat is already booked or paid for this flight';
    END IF;
END//

DELIMITER ;
