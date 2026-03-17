-- Questão 1
SELECT 
    student.ID,
    student.name,
    student.dept_name,
    student.tot_cred,
    takes.course_id,
    takes.sec_id,
    takes.semester,
    takes.year,
    takes.grade
FROM student
JOIN takes 
ON student.ID = takes.ID;


-- Questão 2
SELECT 
    student.ID,
    student.name,
    COUNT(takes.course_id) AS quantidade_cursos
FROM student
JOIN takes 
ON student.ID = takes.ID
WHERE student.dept_name = 'Civil Eng.'
GROUP BY student.ID, student.name
ORDER BY quantidade_cursos DESC;


-- Questão 3
CREATE VIEW civil_eng_students AS
SELECT 
    student.ID,
    student.name,
    COUNT(takes.course_id) AS quantidade_cursos
FROM student
JOIN takes 
ON student.ID = takes.ID
WHERE student.dept_name = 'Civil Eng.'
GROUP BY student.ID, student.name
ORDER BY quantidade_cursos DESC;