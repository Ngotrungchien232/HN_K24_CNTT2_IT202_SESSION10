CREATE DATABASE test;
USE test;

CREATE TABLE Students (
    student_id INT,
    student_name VARCHAR(50) NOT NULL,
    student_phone VARCHAR(11) NOT NULL
);

INSERT INTO Students (student_id, student_name, student_phone)
VALUES
(1, 'Nguyen Van A', '0912345678'),
(2, 'Tran Thi B', '0987654321'),
(3, 'Le Van C', '0901122334'),
(4, 'Pham Thi D', '0933445566'),
(5, 'Hoang Van E', '0977889900');

-- sử dụng view 
create view view_students
as 
select student_name
from Students
where student_phone like '09%'
