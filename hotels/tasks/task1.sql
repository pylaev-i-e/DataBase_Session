-- дополнительно к тому, что есть в БД считаем количество брокнирований и среднее время пребывания
SELECT
    Customer.name,
    Customer.email,
    Customer.phone,
    COUNT(*) AS total_bookings,
    GROUP_CONCAT(DISTINCT Hotel.name ORDER BY Hotel.name SEPARATOR ',') AS hotels,
    AVG(
        DATEDIFF(
            Booking.check_out_date,
            Booking.check_in_date
        )
    ) AS avg_stay_duration

-- выбираем клиентов отеля 
FROM
    Customer
    JOIN Booking ON Customer.ID_customer = Booking.ID_customer
    JOIN Room ON Booking.ID_room = Room.ID_room
    JOIN Hotel ON Room.ID_hotel = Hotel.ID_hotel
GROUP BY
    Customer.ID_customer,
    Customer.name,
    Customer.email,
    Customer.phone

-- фильтруем по брокнированиям
HAVING
    COUNT(*) > 2
    AND COUNT(DISTINCT Hotel.ID_hotel) > 1
ORDER BY total_bookings DESC;
