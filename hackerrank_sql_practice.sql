WITH TABLE_1 AS (SELECT Submissions.hacker_id,name,challenge_id,max(score) AS total
FROM Submissions
INNER JOIN Hackers
ON Hackers.hacker_id = Submissions.hacker_id
GROUP BY Submissions.hacker_id,challenge_id,name
ORDER BY Hackers.hacker_id,challenge_id ASC)
SELECT hacker_id,name,sum(total)
FROM TABLE_1
GROUP BY hacker_id,name
HAVING sum(total)>0
ORDER BY sum(total) DESC, hacker_id ASC;



