CREATE DATABASE ss4;
USE ss4;

CREATE TABLE Teacher(
    teacher_id varchar(10) primary key,
    teacher_name varchar(150) not null,
    teacher_email varchar(150) not null unique    
);

CREATE TABLE Course(
    course_id varchar(10) primary key,
    course_name varchar(150) not null,
    course_description text,
    course_session int check(course_session > 0)
);

CREATE TABLE teacher_course(
    teacher_id varchar(10),
    foreign key(teacher_id) references Teacher(teacher_id),
    course_id varchar(10),
    foreign key(course_id) references course(course_id),
    primary key(teacher_id,course_id)
);

CREATE TABLE Student(
    student_id varchar(10) primary key,
    student_name varchar(150) not null,
    birth date,
    email varchar(150) not null    
);

CREATE TABLE Enrollment(
    enrollment_id int primary key auto_increment,
    enrollment_date date default(now()),
    student_id varchar(10),
    course_id varchar(10),
    foreign key(student_id) references Student(student_id),
    foreign key(course_id) references Course(course_id)
);

CREATE TABLE Score(
    score_id int primary key,
    foreign key(score_id) references enrollment(enrollment_id),
    Final_score decimal(4, 2),
    Mid_score decimal(4, 2)    
);

INSERT INTO Teacher VALUES 
('T01', 'Nguyễn Văn An', 'an.nv@gmail.com'),
('T02', 'Trần Thị Bích', 'bich.tt@gmail.com'),
('T03', 'Lê Hoàng Nam', 'nam.lh@gmail.com'),
('T04', 'Phạm Minh Đức', 'duc.pm@gmail.com'),
('T05', 'Vũ Thùy Linh', 'linh.vt@gmail.com');

INSERT INTO Course VALUES 
('C01', 'Lập trình Java', 'Cơ bản về Java', 12),
('C02', 'Cơ sở dữ liệu', 'Học về SQL', 10),
('C03', 'Phát triển Web', 'HTML, CSS và JS', 15),
('C04', 'Cấu trúc dữ liệu', 'Thuật toán cơ bản', 12),
('C05', 'Mạng máy tính', 'Kiến trúc mạng', 10);

INSERT INTO teacher_course VALUES 
('T01', 'C01'), 
('T02', 'C02'), 
('T03', 'C03'), 
('T04', 'C04'), 
('T05', 'C05');

INSERT INTO Student VALUES 
('S01', 'Nguyễn Vương', '2003-05-15', 'vuong@student.com'),
('S02', 'Lê Tuấn Anh', '2004-02-20', 'anh.lt@student.com'),
('S03', 'Hoàng Minh Tiến', '2003-11-10', 'tien.hm@student.com'),
('S04', 'Phạm Thanh Thảo', '2004-08-05', 'thao.pt@student.com'),
('S05', 'Trần Bảo Ngọc', '2003-01-30', 'ngoc.tb@student.com');

INSERT INTO Enrollment (student_id, course_id) VALUES 
('S01', 'C01'), 
('S01', 'C02'), 
('S02', 'C01'), 
('S03', 'C03'), 
('S04', 'C04');

INSERT INTO Score VALUES 
(1, 9.0, 8.5), 
(2, 8.0, 7.5), 
(3, 7.5, 6.5), 
(4, 8.5, 9.0), 
(5, 6.0, 5.0);

UPDATE Student 
SET email = 'vuong.it@student.com' WHERE student_id = 'S01';

UPDATE Course 
SET course_description = 'Học SQL nâng cao' WHERE course_id = 'C02';

UPDATE Score 
SET Final_score = 9.5 WHERE score_id = 1;

DELETE FROM Score 
WHERE score_id = 5;

DELETE FROM Enrollment 
WHERE enrollment_id = 5;

SELECT *
FROM Student;

SELECT * 
FROM Teacher;

SELECT * 
FROM Course;

SELECT * 
FROM Enrollment;

SELECT * 
FROM Score;