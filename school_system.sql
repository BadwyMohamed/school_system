CREATE DATABASE `school_system`
CHARACTER set utf8mb4
COLLATE utf8mb4_unicode_ci

CREATE TABLE students(
	id int(10)  PRIMARY KEY AUTO_INCREMENT, 
	name VARCHAR(255) NOT NULL,
	email VARCHAR(255) UNIQUE NOT NULL,
	password VARCHAR(255) NOT NULL,
	phone CHAR(15) UNIQUE NOT NULL
);

CREATE TABLE instructors(
	id int(10)  PRIMARY KEY AUTO_INCREMENT, 
	name VARCHAR(255) NOT NULL,
	specialization  VARCHAR(255) NOT NULL,
	phone CHAR(15) UNIQUE NOT NULL
);

CREATE TABLE courses(
	id int(10)  PRIMARY KEY AUTO_INCREMENT, 
	name VARCHAR(255) NOT NULL,
	instructors_id int(10),
	create_at TIMESTAMP,
	constraint fk_instructors_id FOREIGN KEY (instructors_id) REFERENCES instructors(id)
);

CREATE TABLE Enrollments (
    id int(10) PRIMARY KEY AUTO_INCREMENT,
    student_id int(10),
    course_id int(10),
    enrollment_date DATE,
    constraint fk_Students_id FOREIGN KEY (student_id) REFERENCES Students(id),
    constraint fk_Courses_id FOREIGN KEY (course_id) REFERENCES Courses(id)
);

INSERT INTO students (id,name,email,password,phone)
VALUES (1,'islam','islam@gmail.com','456456','01230569340'),
	   (2,'ali','ali@gmail.com','789789','011523569321'),
	   (3,'badwy','badwy@gmail.com','456456','01022761210'),
	   (4,'sara','sara@gmail.com','789789','01013196543'),
	   (5,'mohamed','mohamed@gmail.com','789789','01013196545');

INSERT INTO instructors (id,name,specialization,phone)
VALUES (1,'Dr. Hassan', 'Database','01006762987'),
	   (2,'Dr. Ali', 'Programming','01025715860'),
	   (3,'Dr. Sara', 'Networks','01570110123');

INSERT INTO Courses (name, instructors_id) 
VALUES ('SQL', 1),
	   ('php ', 2),
       ('Java', 3);
      
INSERT INTO Enrollments (student_id, course_id, enrollment_date)
 VALUES (1, 1, '2026-04-01'),
        (2, 2, '2026-04-01'),
		(3, 1, '2026-04-01'),
        (4, 2, '2026-04-01'),
        (5, 3, '2026-04-01');

-----------------------Task_2------------------------------
--1
INSERT INTO students (name, email, password, phone)
VALUES ('omar', 'omar@gmail.com', '123456', '01025867810');

--2
INSERT INTO instructors (name, specialization, phone)
VALUES ('Dr. Ahmed', 'Laravel', '01111111111');

--3
UPDATE students
SET email = 'new_islam@gmail.com'
WHERE id = 1;

--4
INSERT INTO courses (name, instructors_id, create_at)
VALUES ('Laravel', 1, NOW());

--5
INSERT INTO enrollments (student_id, course_id, Enrollment_date)
VALUES (1, 2, CURDATE());

--6
DELETE FROM enrollments
WHERE student_id = 1 AND course_id = 2;

--7
SELECT COUNT(*) AS total_students
FROM students;

--8
SELECT s.name
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.name = 'SQL';

--9
SELECT name,
       (SELECT i.name 
        FROM instructors i 
        WHERE i.id = c.instructors_id) AS instructor_name
FROM courses c;

--10
SELECT c.name, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id;

--11
SELECT c.name
FROM courses c
JOIN enrollments e ON c.id = e.course_id
JOIN students s ON s.id = e.student_id
WHERE s.name = 'islam';

--12
SELECT i.name
FROM instructors i
JOIN courses c ON i.id = c.instructors_id
GROUP BY i.id
HAVING COUNT(c.id) > 1;

--13
SELECT s.name
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
WHERE e.student_id IS NULL;

--14
SELECT i.name, COUNT(c.id) AS courses_count
FROM instructors i
LEFT JOIN courses c ON i.id = c.instructors_id
GROUP BY i.id;

--15
SELECT AVG(student_count) AS avg_students
FROM (
    SELECT COUNT(student_id) AS student_count
    FROM enrollments
    GROUP BY course_id
) AS course_counts;
