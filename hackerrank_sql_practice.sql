SELECT MAX(salary*months),COUNT(name)
FROM Employee
GROUP BY (salary*months)
ORDER BY (salary*months) DESC
LIMIT 1;

