SELECT car_select.car_name, car_select.car_class, car_select.average_position, car_select.race_count, car_select.car_country

FROM (
    SELECT
        Cars.name AS car_name,
        Cars.class AS car_class,
        AVG(Results.position) AS average_position,
        COUNT(*) AS race_count,
        Classes.country AS car_country
    FROM Cars
        JOIN Results ON Cars.name = Results.car
        JOIN Classes ON Cars.class = Classes.class
    GROUP BY Cars.name, Cars.class, Classes.country
) car_select

-- получаем лучшую среднюю позицию по классу
JOIN (
    SELECT car_class, AVG(average_position) AS class_average_position
    FROM (
        SELECT
            Cars.class AS car_class,
            AVG(Results.position) AS average_position
        FROM Cars
            JOIN Results ON Cars.name = Results.car
        GROUP BY Cars.name, Cars.class
    ) inner_stats
    GROUP BY car_class
    HAVING COUNT(*) >= 2
) class_select
ON car_select.car_class = class_select.car_class
    AND car_select.average_position < class_select.class_average_position

ORDER BY car_select.car_class, car_select.average_position;
