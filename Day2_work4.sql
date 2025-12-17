create database collegedb;
use collegedb;


CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    marks INT
);
 
INSERT INTO students VALUES
(1, 'Arjun', 75),
(2, 'Meera', 82),
(3, 'Rohit', 68);

select * from students;

SET SQL_SAFE_UPDATES = 0;

SET autocommit = 0;

START TRANSACTION;
UPDATE students SET marks = 90 WHERE student_name = 'Meera';
COMMIT;

START TRANSACTION;
UPDATE students SET marks = 60 WHERE student_name = 'Rohit';
ROLLBACK;

START TRANSACTION;
UPDATE students SET marks = 80 WHERE student_name = 'Arjun';

SAVEPOINT sp1;

UPDATE students SET marks = 95 WHERE student_name = 'Meera';

ROLLBACK TO sp1;

COMMIT;







