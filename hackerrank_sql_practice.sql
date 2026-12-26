WITH TABLE_1  AS (SELECT Start_Date,End_Date, ROW_NUMBER() OVER (ORDER BY Start_Date ASC) AS GPRW
FROM Projects),
TABLE_2 AS (SELECT (Start_Date-INTERVAL GPRW DAY) AS GP,MIN(Start_Date) AS Start_Date,MAX(End_Date) AS End_Date
FROM TABLE_1
GROUP BY GP)
SELECT Start_Date,End_Date
FROM TABLE_2
ORDER BY DATEDIFF(End_Date,Start_Date), Start_Date ASC;



