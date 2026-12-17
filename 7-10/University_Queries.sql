-- University_Queries.sql
-- Practical Work 7-10: SQL queries for the university database.
-- Run University_Schema_Data.sql first (or open University.db), then execute these queries one by one.
-- Note: the Grades table stores the grade in the column score, so AVG/MAX/MIN use score.

-- ============================================================
-- Part 2
-- ============================================================

-- Q1. All records from Students
SELECT * FROM Students;

-- Q2. Only student IDs, first names and last names
SELECT student_id, first_name, last_name
FROM Students;

-- Q3. All records from Groups
SELECT * FROM Groups;

-- Q4. Names of all subjects
SELECT subject_name
FROM Subjects;

-- ============================================================
-- Part 3
-- ============================================================

-- Q5. Students of one group (group_id = 1, CS-21) using WHERE
SELECT *
FROM Students
WHERE group_id = 1;

-- Q6. Students in alphabetical order using ORDER BY
SELECT *
FROM Students
ORDER BY last_name ASC;

-- Q7. Total number of students using COUNT()
SELECT COUNT(*) AS total_students
FROM Students;

-- Q8. Number of students in each group using GROUP BY
SELECT group_id, COUNT(*) AS student_count
FROM Students
GROUP BY group_id;

-- Q9. Maximum grade using MAX()
SELECT MAX(score) AS max_score
FROM Grades;

-- Q10. Minimum grade using MIN()
SELECT MIN(score) AS min_score
FROM Grades;

-- Q11. Average grade using AVG()
SELECT ROUND(AVG(score), 2) AS average_score
FROM Grades;

-- ============================================================
-- Part 4
-- ============================================================

-- Q12. Students and their group names (INNER JOIN)
SELECT
    Students.first_name,
    Students.last_name,
    Groups.group_name
FROM Students
INNER JOIN Groups
    ON Students.group_id = Groups.group_id;

-- Q13. Students and their grades (INNER JOIN)
SELECT
    Students.student_id,
    Students.first_name,
    Students.last_name,
    Grades.exam_id,
    Grades.score,
    Grades.grade_letter
FROM Students
INNER JOIN Grades
    ON Students.student_id = Grades.student_id;

-- Q14. Student names, subjects and grades (Grades -> Exams -> Subjects)
SELECT
    Students.first_name,
    Students.last_name,
    Subjects.subject_name,
    Grades.score,
    Grades.grade_letter
FROM Grades
INNER JOIN Students ON Grades.student_id = Students.student_id
INNER JOIN Exams    ON Grades.exam_id    = Exams.exam_id
INNER JOIN Subjects ON Exams.subject_id  = Subjects.subject_id
ORDER BY Students.last_name, Subjects.subject_name;

-- Q15a. INNER JOIN with a condition: only students who have a score below 50
SELECT
    Students.student_id,
    Students.last_name,
    Grades.score
FROM Students
INNER JOIN Grades
    ON Students.student_id = Grades.student_id
   AND Grades.score < 50;

-- Q15b. LEFT JOIN with the same condition: all students are kept (NULL when no match)
SELECT
    Students.student_id,
    Students.last_name,
    Grades.score
FROM Students
LEFT JOIN Grades
    ON Students.student_id = Grades.student_id
   AND Grades.score < 50;

-- Q16. Row counts: original tables vs JOIN result
SELECT
    (SELECT COUNT(*) FROM Students) AS students_rows,
    (SELECT COUNT(*) FROM Grades)   AS grades_rows,
    (SELECT COUNT(*) FROM Students INNER JOIN Grades ON Students.student_id = Grades.student_id) AS join_rows;
