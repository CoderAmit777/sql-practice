SELECT
    CASE
        WHEN Grade<8 THEN NULL 
        ELSE Students.Name
    END,
Grades.Grade,Marks
FROM Students
INNER JOIN Grades
ON Students.Marks BETWEEN Grades.Min_Mark AND Grades.Max_Mark
ORDER BY Grade DESC, Name ASC;


