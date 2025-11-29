
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(50),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);
INSERT INTO Students(student_id,name,age,department)
VALUES(1, 'Leela' ,17, 'IT'),
(2, 'Manasa' ,15,'CSE'),
(3,  'Chathu' ,15,'CSE');
INSERT INTO Marks(mark_id,student_id,subject,marks)
VALUES (100,1,'Chemistry',99),
(101,2,'Maths',99),
(102,3,'Physics',98);
SELECT Students.name, Marks.subject, Marks.marks
FROM Students
JOIN Marks ON Students.student_id = Marks.student_id;