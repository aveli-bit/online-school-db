-- 1. Успеваемость по курсам. COUNT(DISTINCT) считает студентов,
-- а COUNT(g.score) считает выставленные оценки.
SELECT c.title AS course,
       COUNT(DISTINCT e.student_id) AS students_count,
       COUNT(g.score) AS grades_count,
       ROUND(AVG(g.score), 2) AS avg_score
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_id = c.id
LEFT JOIN grades AS g ON g.enrollment_id = e.id
GROUP BY c.id, c.title
ORDER BY c.id;

-- 2. Курсы, на которые ещё никто не записался.
SELECT c.title AS course
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_id = c.id
WHERE e.id IS NULL
ORDER BY c.id;

-- 3. Три студента с наибольшим средним баллом по всем оценкам.
SELECT s.full_name AS student,
       ROUND(AVG(g.score), 2) AS avg_score
FROM students AS s
JOIN enrollments AS e ON e.student_id = s.id
JOIN grades AS g ON g.enrollment_id = e.id
GROUP BY s.id, s.full_name
ORDER BY AVG(g.score) DESC, s.full_name ASC, s.id ASC
LIMIT 3;
