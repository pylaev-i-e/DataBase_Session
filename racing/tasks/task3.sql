SELECT car_select.car_name, car_select.car_class, car_select.average_position, car_select.race_count, car_select.car_country, class_select.total_races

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

-- получаем классы авто с минимальной средней позицией
JOIN (
    SELECT class_stats.car_class, class_stats.total_races
    FROM (
        SELECT
            Cars.class AS car_class,
            AVG(Results.position) AS class_avg_position,
            COUNT(*) AS total_races
        FROM Cars
            JOIN Results ON Cars.name = Results.car
        GROUP BY Cars.class
    ) class_stats
    JOIN (
        SELECT MIN(class_avg_position) AS min_class_avg_position
        FROM (
            SELECT
                Cars.class AS car_class,
                AVG(Results.position) AS class_avg_position
            FROM Cars
                JOIN Results ON Cars.name = Results.car
            GROUP BY Cars.class
        ) inner_stats
    ) class_min
    ON class_stats.class_avg_position = class_min.min_class_avg_position
) class_select
ON car_select.car_class = class_select.car_class;
