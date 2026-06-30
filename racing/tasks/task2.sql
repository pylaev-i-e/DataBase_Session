SELECT car_select.car_name, car_select.car_class, car_select.average_position, car_select.race_count, car_select.car_country

-- расширяем логику из task1 страной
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

-- находим наименьшую среднюю позицию в гонках среди всех автомобилей
JOIN (
    SELECT MIN(average_position) AS min_avg_position
    FROM (
        SELECT
            AVG(Results.position) AS average_position
        FROM Cars
            JOIN Results ON Cars.name = Results.car
        GROUP BY Cars.name, Cars.class
    ) inner_stats
) car_min
ON car_select.average_position = car_min.min_avg_position

-- при равенстве выбираем по имени
ORDER BY car_select.car_name
LIMIT 1;
