INSERT IGNORE INTO Passengers (passenger_id, first_name, last_name, passport_number, phone, email) VALUES
    (1, 'Ivan', 'Petrov', 'RU451234567', '+7-921-345-67-10', 'ivan.petrov@example.com'),
    (2, 'Anna', 'Sokolova', 'RU401122334', '+7-916-225-14-88', 'anna.sokolova@example.com'),
    (3, 'Mikhail', 'Volkov', 'RU551987654', '+7-903-778-90-12', 'mikhail.volkov@example.com'),
    (4, 'Elena', 'Morozova', 'RU701234890', '+7-985-664-23-77', 'elena.morozova@example.com'),
    (5, 'Dmitry', 'Kuznetsov', 'RU631119876', '+7-911-503-42-18', 'dmitry.kuznetsov@example.com'),
    (6, 'Sofia', 'Lebedeva', 'RU521456789', '+7-926-118-55-04', 'sofia.lebedeva@example.com'),
    (7, 'Artem', 'Smirnov', 'RU741258963', '+7-999-214-80-31', 'artem.smirnov@example.com'),
    (8, 'Maria', 'Fedorova', 'RU381357924', '+7-910-732-46-29', 'maria.fedorova@example.com'),
    (9, 'Nikita', 'Orlov', 'RU601020304', '+7-929-601-12-45', 'nikita.orlov@example.com'),
    (10, 'Polina', 'Vasileva', 'RU491234321', '+7-915-346-17-91', 'polina.vasileva@example.com');

INSERT IGNORE INTO Airlines (airline_id, name, country, code) VALUES
    (1, 'Aeroflot', 'Russia', 'SU'),
    (2, 'S7 Airlines', 'Russia', 'S7'),
    (3, 'Turkish Airlines', 'Turkey', 'TK'),
    (4, 'Emirates', 'United Arab Emirates', 'EK'),
    (5, 'Lufthansa', 'Germany', 'LH');

INSERT IGNORE INTO Airports (airport_id, name, city, country, iata_code) VALUES
    (1, 'Sheremetyevo International Airport', 'Moscow', 'Russia', 'SVO'),
    (2, 'Pulkovo Airport', 'Saint Petersburg', 'Russia', 'LED'),
    (3, 'Sochi International Airport', 'Sochi', 'Russia', 'AER'),
    (4, 'Kazan International Airport', 'Kazan', 'Russia', 'KZN'),
    (5, 'Istanbul Airport', 'Istanbul', 'Turkey', 'IST'),
    (6, 'Dubai International Airport', 'Dubai', 'United Arab Emirates', 'DXB'),
    (7, 'Frankfurt Airport', 'Frankfurt', 'Germany', 'FRA'),
    (8, 'Tolmachevo Airport', 'Novosibirsk', 'Russia', 'OVB');

INSERT IGNORE INTO Flights (
    flight_id,
    airline_id,
    departure_airport_id,
    arrival_airport_id,
    departure_time,
    arrival_time,
    price
) VALUES
    (1, 1, 1, 2, '2026-06-01 08:15:00', '2026-06-01 09:45:00', 7800.00),
    (2, 2, 2, 3, '2026-06-02 11:30:00', '2026-06-02 16:05:00', 14200.00),
    (3, 1, 1, 5, '2026-06-03 07:40:00', '2026-06-03 12:30:00', 26500.00),
    (4, 3, 5, 7, '2026-06-04 14:10:00', '2026-06-04 16:25:00', 21900.00),
    (5, 4, 6, 1, '2026-06-05 03:20:00', '2026-06-05 08:10:00', 35100.00),
    (6, 5, 7, 1, '2026-06-06 10:50:00', '2026-06-06 15:10:00', 33800.00),
    (7, 2, 1, 8, '2026-06-07 19:25:00', '2026-06-08 03:35:00', 18800.00),
    (8, 1, 4, 1, '2026-06-08 06:45:00', '2026-06-08 08:25:00', 6900.00),
    (9, 3, 1, 6, '2026-06-09 22:15:00', '2026-06-10 04:55:00', 30100.00),
    (10, 4, 6, 5, '2026-06-10 13:00:00', '2026-06-10 17:45:00', 24800.00),
    (11, 5, 7, 5, '2026-06-11 09:35:00', '2026-06-11 13:40:00', 17600.00),
    (12, 2, 8, 4, '2026-06-12 15:05:00', '2026-06-12 18:00:00', 11900.00);

INSERT IGNORE INTO Tickets (ticket_id, passenger_id, flight_id, seat_number, booking_date, status) VALUES
    (1, 1, 1, '12A', '2026-05-10 09:20:00', 'paid'),
    (2, 2, 1, '12B', '2026-05-10 10:05:00', 'booked'),
    (3, 3, 2, '8C', '2026-05-11 14:30:00', 'paid'),
    (4, 4, 3, '21F', '2026-05-12 16:45:00', 'paid'),
    (5, 5, 4, '5A', '2026-05-13 11:10:00', 'cancelled'),
    (6, 6, 5, '18D', '2026-05-14 08:55:00', 'booked'),
    (7, 7, 6, '3C', '2026-05-15 19:40:00', 'paid'),
    (8, 8, 7, '14A', '2026-05-16 12:25:00', 'paid'),
    (9, 9, 8, '9B', '2026-05-17 13:15:00', 'booked'),
    (10, 10, 9, '22E', '2026-05-18 17:50:00', 'paid'),
    (11, 1, 10, '6F', '2026-05-19 09:35:00', 'cancelled'),
    (12, 3, 11, '10D', '2026-05-20 15:05:00', 'booked'),
    (13, 6, 12, '2A', '2026-05-21 07:45:00', 'paid'),
    (14, 8, 3, '22A', '2026-05-22 18:10:00', 'paid'),
    (15, 2, 7, '16C', '2026-05-23 20:30:00', 'cancelled');
