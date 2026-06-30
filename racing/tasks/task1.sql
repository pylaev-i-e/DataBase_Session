SELECT car_select.car_name, car_select.car_class, car_select.average_position, car_select.race_count

-- получаем среднюю позицию и число готнок
FROM (
    SELECT
        Cars.name AS car_name,
        Cars.class AS car_class,
        AVG(Results.position) AS average_position,
        COUNT(*) AS race_count
    FROM Cars
        JOIN Results ON Cars.name = Results.car
    GROUP BY Cars.name, Cars.class
) car_select

-- получаем средний результат
JOIN (
    SELECT car_class, MIN(average_position) AS min_avg_position
    FROM (
        SELECT
            Cars.class AS car_class,
            AVG(Results.position) AS average_position
        FROM Cars
            JOIN Results ON Cars.name = Results.car
        GROUP BY Cars.name, Cars.class
    ) inner_stats
    GROUP BY car_class
) car_min

-- выбираем по минимальному среднему
ON car_select.car_class = car_min.car_class
    AND car_select.average_position = car_min.min_avg_position

ORDER BY car_select.average_position;
