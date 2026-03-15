CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    full_name TEXT,
    group_name TEXT,
    course INTEGER,
    avg_grade REAL,
    is_active INTEGER,
    scholarship REAL,
    enrolled_year INTEGER
);
INSERT INTO students VALUES
(1,'Іван Іванов','ІПЗ-11',1,78,1,1000,2024),
(2,'Марія Іваненко','ІПЗ-11',1,92,1,2000,2024),
(3,'Олег Коваленко','ІПЗ-21',2,85,1,1500,2023),
(4,'Анна Шевченко','ІПЗ-21',2,65,1,0,2023),
(5,'Андрій Бондаренко','ІПЗ-21',2,55,0,0,2023),
(6,'Олена Ткаченко','ІПЗ-31',3,88,1,1500,2022),
(7,'Петро Сидоренко','ІПЗ-31',3,91,1,2000,2022),
(8,'Ірина Мельник','ІПЗ-31',3,72,1,1000,2022),
(9,'Василь Кравченко','ІПЗ-41',4,95,1,2000,2021),
(10,'Світлана Сухецька','ІПЗ-41',4,60,0,0,2021),
(11,'Юрій Марченко','ІПЗ-11',1,45,1,0,2024),
(12,'Наталія Лисенко','ІПЗ-21',2,82,1,1000,2023),
(13,'Максим Романенко','ІПЗ-31',3,67,1,0,2022),
(14,'Оксана Павленко','ІПЗ-41',4,89,1,1500,2021),
(15,'Дмитро Яценко','ІПЗ-11',1,74,0,0,2024);
SELECT * FROM students;

SELECT full_name, group_name, avg_grade
FROM students;

SELECT DISTINCT group_name
FROM students;

SELECT *
FROM students
WHERE group_name = 'ІПЗ-21';

SELECT *
FROM students
WHERE avg_grade >= 80;

SELECT *
FROM students
WHERE avg_grade BETWEEN 60 AND 80;

SELECT *
FROM students
WHERE is_active = 0;

SELECT *
FROM students
WHERE course = 2 AND avg_grade > 85;


SELECT *
FROM students
ORDER BY avg_grade DESC;

SELECT *
FROM students
ORDER BY full_name ASC;

SELECT *
FROM students
WHERE group_name = 'ІПЗ-21'
ORDER BY avg_grade DESC;

SELECT *
FROM students
ORDER BY group_name ASC, full_name ASC;

SELECT *
FROM students
WHERE course = 3
ORDER BY scholarship DESC, avg_grade DESC;


SELECT *
FROM students
WHERE is_active = 1 AND avg_grade >= 90
ORDER BY avg_grade DESC, full_name ASC;

SELECT *
FROM students
WHERE scholarship = 0 AND avg_grade >= 75;

SELECT *
FROM students
WHERE (course = 1 OR course = 2) AND avg_grade < 60
ORDER BY avg_grade ASC;

SELECT *
FROM students
WHERE group_name = 'ІПЗ-11' AND enrolled_year > 2023
ORDER BY enrolled_year DESC;









