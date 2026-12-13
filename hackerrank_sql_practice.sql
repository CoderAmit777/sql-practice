SELECT Submissions.hacker_id,name
FROM Submissions
INNER JOIN Challenges
ON Submissions.challenge_id = Challenges.challenge_id 
INNER JOIN Difficulty 
ON Challenges.diFficultY_level = Difficulty.difficulty_level
INNER JOIN Hackers ON Submissions.hacker_id = Hackers.hacker_id
WHERE Submissions.score = Difficulty.score
GROUP BY Submissions.hacker_id,name
HAVING COUNT(Submissions.score)>1
ORDER BY COUNT(Submissions.score) DESC, Submissions.hacker_id ASC;


