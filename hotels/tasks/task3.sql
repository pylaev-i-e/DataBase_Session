SELECT
    customer_hotels.ID_customer,
    customer_hotels.name,
    CASE
        WHEN SUM(customer_hotels.hotel_category = 'Дорогой') > 0 THEN 'Дорогой'
        WHEN SUM(customer_hotels.hotel_category = 'Средний') > 0 THEN 'Средний'
        ELSE 'Дешевый'
    END AS preferred_hotel_type,
    GROUP_CONCAT(DISTINCT customer_hotels.hotel_name ORDER BY customer_hotels.hotel_name SEPARATOR ',') AS visited_hotels


FROM ( 
    SELECT
        Customer.ID_customer,
        Customer.name,
        hotel_categories.hotel_category,
        hotel_categories.name AS hotel_name
    FROM
        Customer
        JOIN Booking ON Customer.ID_customer = Booking.ID_customer
        JOIN Room ON Booking.ID_room = Room.ID_room
        JOIN (

            -- селект отеля по ценовому сегменту
            SELECT
                Hotel.ID_hotel,
                Hotel.name,
                CASE
                    WHEN AVG(Room.price) < 175 THEN 'Дешевый'
                    WHEN AVG(Room.price) <= 300 THEN 'Средний'
                    ELSE 'Дорогой'
                END AS hotel_category
            FROM
                Hotel
                JOIN Room ON Hotel.ID_hotel = Room.ID_hotel
            GROUP BY
                Hotel.ID_hotel,
                Hotel.name
        ) AS hotel_categories ON Room.ID_hotel = hotel_categories.ID_hotel
) AS customer_hotels

GROUP BY
    customer_hotels.ID_customer,
    customer_hotels.name

ORDER BY
    CASE preferred_hotel_type
        WHEN 'Дешевый' THEN 1
        WHEN 'Средний' THEN 2
        WHEN 'Дорогой' THEN 3
    END,
    ID_customer;
