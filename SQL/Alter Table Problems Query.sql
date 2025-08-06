create database studentManagement;
use studentManagement;
CREATE TABLE students (
  student_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE,
  age INT CHECK (age >= 18),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER table students ADD phone varchar(15);
ALTER TABLE students MODIFY name VARCHAR(150) NOT NULL;
ALTER TABLE students MODIFY age INT NULL CHECK (age >= 18);
ALTER TABLE students DROP COLUMN phone;

ALTER TABLE students RENAME COLUMN email TO student_email;
RENAME TABLE students TO college_students;
ALTER TABLE college_students DROP CONSTRAINT college_students_chk_1;
ALTER TABLE college_students ALTER COLUMN age SET DEFAULT 18;
ALTER TABLE college_students ADD status VARCHAR(20) DEFAULT 'active';

