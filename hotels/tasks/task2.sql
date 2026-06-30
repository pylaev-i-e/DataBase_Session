SELECT
    Customer.ID_customer,
    Customer.name,
    COUNT(*) AS total_bookings,
    SUM(Room.price) AS total_spent,
    COUNT(DISTINCT Hotel.ID_hotel) AS unique_hotels

-- выбираем клиентов отеля 
FROM
    Customer
    JOIN Booking ON Customer.ID_customer = Booking.ID_customer
    JOIN Room ON Booking.ID_room = Room.ID_room
    JOIN Hotel ON Room.ID_hotel = Hotel.ID_hotel
GROUP BY
    Customer.ID_customer,
    Customer.name

-- фильтр по количеству бронирований и сумме
-- свел в один запрос с тремя условиями, короче чем несколько подзапросов
HAVING
    COUNT(*) > 2
    AND COUNT(DISTINCT Hotel.ID_hotel) > 1
    AND SUM(Room.price) > 500
ORDER BY total_spent;
