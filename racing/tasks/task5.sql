SELECT car_select.car_name, car_select.car_class, car_select.average_position, car_select.race_count, car_select.car_country, class_select.total_races, class_select.low_position_count

-- получаем среднюю позицию, число гонок и страну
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

-- получаем классы с наибольшим числом машин с низкой позицией
JOIN (
    SELECT class_metrics.car_class, class_metrics.low_position_count, class_metrics.total_races
    FROM (
        SELECT
            car_class,
            SUM(
                CASE
                    WHEN average_position > 3.0 THEN 1
                    ELSE 0
                END
            ) AS low_car_count,
            SUM(
                CASE
                    WHEN average_position >= 3.0 THEN 1
                    ELSE 0
                END
            ) AS low_position_count,
            SUM(race_count) AS total_races
        FROM (
            SELECT
                Cars.class AS car_class,
                AVG(Results.position) AS average_position,
                COUNT(*) AS race_count
            FROM Cars
                JOIN Results ON Cars.name = Results.car
            GROUP BY Cars.name, Cars.class
        ) inner_stats
        GROUP BY car_class
    ) class_metrics
    JOIN (
        SELECT MAX(low_car_count) AS max_low_car_count
        FROM (
            SELECT
                car_class,
                SUM(
                    CASE
                        WHEN average_position > 3.0 THEN 1
                        ELSE 0
                    END
                ) AS low_car_count
            FROM (
                SELECT
                    Cars.class AS car_class,
                    AVG(Results.position) AS average_position
                FROM Cars
                    JOIN Results ON Cars.name = Results.car
                GROUP BY Cars.name, Cars.class
            ) inner_stats
            GROUP BY car_class
        ) class_stats
    ) class_max
    ON class_metrics.low_car_count = class_max.max_low_car_count
) class_select
ON car_select.car_class = class_select.car_class

WHERE car_select.average_position > 3.0

ORDER BY class_select.low_position_count DESC;
