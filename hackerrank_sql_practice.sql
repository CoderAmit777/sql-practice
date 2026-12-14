SELECT id,age,coins_needed,power
FROM Wands
INNER JOIN Wands_Property
ON Wands.code = Wands_Property.code AND Wands_Property.is_evil = 0
WHERE (age,coins_needed,power) IN (SELECT age, MIN(coins_needed),power
FROM Wands
INNER JOIN Wands_Property
ON Wands.code = Wands_Property.code
GROUP BY Wands_Property.age,power
ORDER by age DESC)
ORDER BY power DESC, age DESC;
/*
SELECT MIN(coins_needed)
FROM Wands
INNER JOIN Wands_Property
ON Wands.code = Wands_Property.code AND Wands_Property.is_evil = 0
GROUP BY Wands.code,power
ORDER by power DESC;
*/



