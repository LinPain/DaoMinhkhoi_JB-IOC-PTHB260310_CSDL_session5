CREATE TABLE students (
	Student_id SERIAL PRIMARY KEY,
	full_name VARCHAR(100)
	major VARCHAR(50)
);
CREATE TABLE courses (
	course_id SERIAL PRIMARY KEY
	course_name VARCHAR(100)
	credit INT
);
CREATE TABLE enrollments (
	student_id  INT REFERENCES students(student_id),
	course_id  INT REFERENCES courses(course_id),
	score NUMERIC(5,2)
)
--Data
INSERT INTO students (full_name, major) VALUES 
('Nguyễn Văn A', 'CNTT'), ('Trần Thị B', 'Kinh tế'), ('Lê Văn C', 'CNTT');

INSERT INTO courses (course_name, credit) VALUES 
('Cơ sở dữ liệu', 3), ('Lập trình Java', 4), ('Kinh tế vĩ mô', 3);

INSERT INTO enrollments (student_id, course_id, score) VALUES 
(1, 1, 8.5), (1, 2, 9.2), (2, 3, 7.0), (3, 1, 6.5), (3, 2, 7.8);
--1
SELECT 
    s.full_name AS "Tên sinh viên", 
    c.course_name AS "Môn học", 
    e.score AS "Điểm"
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;
--2
SELECT 
    s.full_name,
    AVG(e.score) AS "Điểm trung bình",
    MAX(e.score) AS "Điểm cao nhất",
    MIN(e.score) AS "Điểm thấp nhất"
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.full_name;
--3
SELECT 
    s.major, 
    AVG(e.score) AS "GPA Ngành"
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.major
HAVING AVG(e.score) > 7.5;
--4
SELECT 
    s.full_name, 
    c.course_name, 
    c.credit, 
    e.score
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;
--5
SELECT s.full_name, AVG(e.score) AS personal_avg
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.full_name
HAVING AVG(e.score) > (SELECT AVG(score) FROM enrollments);
--6
-- UNION: Sinh viên có điểm >= 9 HOẶC đã học ít nhất 1 môn
SELECT student_id FROM enrollments WHERE score >= 9
UNION
SELECT student_id FROM enrollments;

-- INTERSECT: Sinh viên VỪA có điểm >= 9 VỪA đã học ít nhất 1 môn
SELECT student_id FROM enrollments WHERE score >= 9
INTERSECT
SELECT student_id FROM enrollments;
