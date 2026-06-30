SELECT Vehicle.maker, Vehicle.model, Car.horsepower, Car.engine_capacity, 'Car' AS vehicle_type
-- выбираем автомобили из базы Vehicle по требованиям
FROM Vehicle
    JOIN Car ON Vehicle.model = Car.model
WHERE
    Car.horsepower > 150
    AND Car.engine_capacity < 3
    AND Car.price < 35000
UNION ALL
SELECT Vehicle.maker, Vehicle.model, Motorcycle.horsepower, Motorcycle.engine_capacity, 'Motorcycle' AS vehicle_type

-- выборка мотоциклов
FROM Vehicle
    JOIN Motorcycle ON Vehicle.model = Motorcycle.model
WHERE
    Motorcycle.horsepower > 150
    AND Motorcycle.engine_capacity < 1.5
    AND Motorcycle.price < 20000
UNION ALL

-- выборка велосипедов
SELECT
    Vehicle.maker,
    Vehicle.model,
    NULL AS horsepower,
    NULL AS engine_capacity,
    'Bicycle' AS vehicle_type
FROM Vehicle
    JOIN Bicycle ON Vehicle.model = Bicycle.model
WHERE
    Bicycle.gear_count > 18
    AND Bicycle.price < 4000

-- сортировка по мощности, по убыванию. Велосипеды без мощности идут последними.
ORDER BY horsepower IS NULL, horsepower DESC;