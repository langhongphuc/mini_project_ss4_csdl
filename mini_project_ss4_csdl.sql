CREATE DATABASE mini_project_ss4_csdl;
USE mini_project_ss4_csdl;

CREATE TABLE Student (
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR (50) NOT NULL,
    student_date DATE NOT NULL,
    student_email VARCHAR (50) NOT NULL UNIQUE
);

CREATE TABLE Instructor (
	instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    instructor_name VARCHAR (50) NOT NULL,
    instructor_email VARCHAR (50) NOT NULL UNIQUE
);

CREATE TABLE Course (
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR (50) NOT NULL UNIQUE,
    course_description VARCHAR (200) NOT NULL,
    course_lesson INT CHECK (course_lesson > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
	enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
	student_id INT NOT NULL,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
	FOREIGN KEY (course_id) REFERENCES Course(course_id),
	UNIQUE (student_id, course_id)
);

CREATE TABLE Score (
	student_id INT PRIMARY KEY,
    course_id INT PRIMARY KEY,
    midterm_score INT CHECK (midterm_score > 0),
    final_grade INT CHECK (final_grade > 0),
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student
VALUES ('Nguyễn Thiên Long', '01-01-2007', 'longthien@gmail.com'),
	   ('Phạm Văn Cường', '02-02-2007', 'vancuong@gmail.com'),
	   ('Lê Thị Bình', '03-03-2007', 'lebinh@gmail.com'),
	   ('Trần Ngọc Anh', '04-04-2007', 'ngocanh@gmail.com'),
	   ('Vũ Việt Hùng', '05-05-2007', 'viethung@gmail.com');
	
INSERT INTO Instructor
VALUES ('Phan Vũ Hoàng', 'vuhoang@gmail.com'),
	   ('Phùng Văn Quang', 'phungquang@gmail.com'),
	   ('Nguyễn Viết Lâm', 'vietlam@gmail.com'),
	   ('Bùi Văn Nam', 'vannam@gmail.com'),
	   ('Đặng Thành Dương', 'thanhduong@gmail.com');
       
INSERT INTO Course (course_name, course_description, course_lesson, instructor_id)
VALUES ('Toán', 'Đạo hàm', 3, 1),
	   ('Văn', 'Văn nghị luận', 4, 2),
	   ('Anh', 'Câu bị động', 3, 3),
	   ('Hóa', 'Polymer', 5, 4),
	   ('Vật lí', 'Từ trường', 2, 5);
       
INSERT INTO Enrollment (student_id, course_id, enrollment_date)
VALUES (1, 1, '01-01-2026'),
	   (2, 2, '02-02-2026'),
	   (3, 3, '03-03-2026'),
	   (4, 4, '04-04-2026'),
	   (5, 5, '05-05-2026');
       
INSERT INTO Score (student_id, course_id, midterm_score, final_grade)
VALUES (1, 1, 9, 10),
	   (2, 2, 8, 10),
       (3, 3, 10, 9.5),
       (4, 4, 9.5, 9),
       (5, 5, 8.5, 10);
       
UPDATE Student
SET student_email = 'thienlong@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET course_description = 'Nhiệt dung riêng'
WHERE course_id = 5;

UPDATE Score
SET final_grade = 9
WHERE student_id = 3;

DELETE FROM Score
WHERE student_id = 2;

DELETE FROM Enrollment
WHERE student_id = 2;

SELECT student_name FROM Student;
SELECT instructor_name FROM Instructor;
SELECT course_name FROM Course;
SELECT * FROM Enrollment;
SELECT midterm_score FROM Score;
SELECT final_grade FROM Score;