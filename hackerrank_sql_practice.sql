WITH TABLE_1 AS (SELECT A2.Name AS STU_NAME,P2.salary as stu_salary,A1.Name AS FRI_NAME,P1.salary AS fri_salary
FROM Students AS A1
INNER JOIN Friends
ON A1.ID = Friends.Friend_ID
INNER JOIN Students AS A2
ON A2.ID = Friends.ID
INNER JOIN Packages AS P1
ON A1.ID = P1.ID
INNER JOIN Packages AS P2
ON A2.ID = P2.ID)
SELECT STU_NAME
FROM TABLE_1
WHERE fri_salary>stu_salary
ORDER BY fri_salary;



