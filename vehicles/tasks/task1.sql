SELECT Vehicle.maker, Vehicle.model
FROM Vehicle
-- выбираем мотоциклы из базы Vehicle
JOIN Motorcycle ON Vehicle.model = Motorcycle.model
-- фильтруем по цене и мощности
WHERE Motorcycle.horsepower > 150
  AND Motorcycle.price < 20000
  AND Motorcycle.type = 'Sport'
ORDER BY Motorcycle.horsepower DESC; -- сортируем  в порядке убывания
