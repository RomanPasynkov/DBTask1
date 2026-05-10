# Команды для проверки объектов базы данных

Файлы нужно запускать в таком порядке:

```sql
SOURCE create_tables.sql;
SOURCE seed_data.sql;
SOURCE views_routines_triggers.sql;
```

Если SQL-клиент не поддерживает `SOURCE`, откройте и выполните файлы вручную в том же порядке.

## Проверка представлений

Посмотреть расписание рейсов:

```sql
SELECT * FROM v_flight_schedule;
```

Посмотреть подробную информацию по билетам:

```sql
SELECT * FROM v_ticket_details;
```

Посмотреть сводку продаж по авиакомпаниям:

```sql
SELECT * FROM v_airline_sales_summary;
```

Можно проверить отдельную авиакомпанию:

```sql
SELECT *
FROM v_airline_sales_summary
WHERE airline_code = 'SU';
```

## Проверка функции

Получить длительность рейса с `flight_id = 1` в минутах:

```sql
SELECT GetFlightDurationMinutes(1) AS duration_minutes;
```

Проверить функцию сразу для всех рейсов:

```sql
SELECT
    flight_id,
    departure_time,
    arrival_time,
    GetFlightDurationMinutes(flight_id) AS duration_minutes
FROM Flights;
```

## Проверка процедур

Добавить новый билет через процедуру `AddTicket`:

```sql
CALL AddTicket(16, 4, 5, '11A', 'booked');
```

Проверить, что билет добавился:

```sql
SELECT *
FROM v_ticket_details
WHERE ticket_id = 16;
```

Отменить билет через процедуру `CancelTicket`:

```sql
CALL CancelTicket(16);
```

Проверить, что статус изменился на `cancelled`:

```sql
SELECT ticket_id, status
FROM Tickets
WHERE ticket_id = 16;
```

## Проверка триггера

Триггер `trg_tickets_before_insert` срабатывает автоматически перед добавлением билета.

Проверить автоматическую подстановку `booking_date` и `status`:

```sql
INSERT INTO Tickets (
    ticket_id,
    passenger_id,
    flight_id,
    seat_number,
    booking_date,
    status
) VALUES (
    17,
    5,
    2,
    '19C',
    NULL,
    NULL
);
```

Проверить результат:

```sql
SELECT ticket_id, booking_date, status
FROM Tickets
WHERE ticket_id = 17;
```

Ожидаемо: `booking_date` будет заполнена текущим временем, `status` будет `booked`.

Проверить запрет двойного бронирования одного места:

```sql
INSERT INTO Tickets (
    ticket_id,
    passenger_id,
    flight_id,
    seat_number,
    booking_date,
    status
) VALUES (
    18,
    6,
    2,
    '19C',
    NOW(),
    'paid'
);
```

Ожидаемо: команда должна завершиться ошибкой:

```text
Seat is already booked or paid for this flight
```

## Очистка тестовых данных

Если после проверки нужно удалить тестовые билеты:

```sql
DELETE FROM Tickets
WHERE ticket_id IN (16, 17, 18);
```
