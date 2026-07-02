-- # PostgreSQL with Docker - Quick Notes

-- 1. Create PostgreSQL Docker Container
-- ------------------------------------
-- docker run -d --name youtube_pg -e POSTGRES_PASSWORD=postgres -p 5433:5432 postgres:18

-- Explanation:
-- - docker run      → Create and start a container
-- - -d              → Run in background (Detached mode)
-- - --name          → Container name (youtube_pg)
-- - -e              → Set environment variable
-- - POSTGRES_PASSWORD=postgres → Password for postgres user
-- - -p 5433:5432    → Map Host Port 5433 → Container Port 5432
-- - postgres:18     → PostgreSQL version 18 image

-- ------------------------------------------------------------

-- 2. Open PostgreSQL Terminal
-- ---------------------------
-- docker exec -it youtube_pg psql -U postgres

-- Explanation:
-- - docker exec     → Run command inside a running container
-- - -it             → Interactive terminal
-- - youtube_pg      → Container name
-- - psql            → PostgreSQL command-line client
-- - -U postgres     → Login as postgres user

-- ------------------------------------------------------------
-- 3. Create Database
-- ------------------
-- CREATE DATABASE youtube_db;

-- Explanation:
-- - CREATE DATABASE → Creates a new database
-- - youtube_db      → Database name

-- Switch to database:
-- \c youtube_db






-- create table students(
--     student_id serial primary key,
--     name varchar(50) not null,
--     branch varchar(50) not null
-- );


-- create table exam_scores(
--     score_id serial primary key,
--     student_id  int  not null references students(student_id),
--     subject varchar(30) not null,
--     score int not null check (score between 0 and 100),
--     exam_month varchar(50) not null
-- );

-- create table projects(
--     project_id serial primary key,
--     student_id  int  not null references students(student_id),
--     title varchar(80) not null,
--     marks int not null check (marks between 0 and 100)
-- );

-- INSERT INTO students (name, branch) VALUES
-- ('Aarav Sharma', 'Computer Science'),
-- ('Priya Singh', 'Information Technology'),
-- ('Rohan Verma', 'Electronics'),
-- ('Sneha Gupta', 'Mechanical'),
-- ('Karan Mehta', 'Civil'),
-- ('Ananya Kapoor', 'Computer Science'),
-- ('Rahul Yadav', 'Electrical'),
-- ('Neha Arora', 'Information Technology'),
-- ('Vikas Kumar', 'Mechanical'),
-- ('Pooja Sharma', 'Civil'),
-- ('Aditya Jain', 'Computer Science'),
-- ('Simran Kaur', 'Electronics'),
-- ('Harsh Patel', 'Electrical'),
-- ('Ritika Das', 'Information Technology'),
-- ('Mohit Saini', 'Civil'),
-- ('Isha Malhotra', 'Computer Science'),
-- ('Nikhil Sharma', 'Mechanical'),
-- ('Kavya Bansal', 'Electronics'),
-- ('Arjun Singh', 'Electrical'),
-- ('Mehak Verma', 'Information Technology');


-- INSERT INTO exam_scores (student_id, subject, score, exam_month) VALUES
-- (1,'DBMS',88,'January'),
-- (2,'OS',76,'January'),
-- (3,'DSA',91,'February'),
-- (4,'Maths',69,'February'),
-- (5,'Physics',82,'March'),
-- (6,'Java',95,'March'),
-- (7,'Networks',74,'April'),
-- (8,'DBMS',81,'April'),
-- (9,'OS',67,'May'),
-- (10,'DSA',89,'May'),
-- (11,'Java',92,'June'),
-- (12,'Physics',78,'June'),
-- (13,'Networks',84,'July'),
-- (14,'DBMS',73,'July'),
-- (15,'Maths',86,'August'),
-- (16,'Java',97,'August'),
-- (17,'OS',79,'September'),
-- (18,'Physics',88,'September'),
-- (19,'DSA',93,'October'),
-- (20,'Networks',71,'October');


-- INSERT INTO projects (student_id, title, marks) VALUES
-- (1,'Library Management System',91),
-- (2,'Hospital Management System',84),
-- (3,'Online Quiz Portal',88),
-- (4,'Weather Forecast App',73),
-- (5,'Banking Management System',81),
-- (6,'E-Commerce Website',95),
-- (7,'Inventory Management',77),
-- (8,'Student Portal',83),
-- (9,'Restaurant Management',75),
-- (10,'Attendance System',86),
-- (11,'Chat Application',94),
-- (12,'Movie Recommendation System',82),
-- (13,'Portfolio Website',79),
-- (14,'Online Food Ordering',87),
-- (15,'Expense Tracker',80),
-- (16,'Crop Disease Detection',98),
-- (17,'AI Chatbot',89),
-- (18,'Face Recognition System',92),
-- (19,'Job Portal',90),

-- INSERT INTO exam_scores (student_id, subject, score, exam_month) VALUES
-- (1, 'Java', 91, 'November'),
-- (2, 'DBMS', 84, 'February'),
-- (3, 'Networks', 87, 'March'),
-- (4, 'Physics', 75, 'April'),
-- (5, 'Maths', 90, 'May'),
-- (6, 'DSA', 96, 'June'),
-- (7, 'OS', 80, 'July'),
-- (8, 'Java', 88, 'August'),
-- (1, 'DSA', 93, 'December'),
-- (3, 'DBMS', 89, 'January');

-- INSERT INTO projects (student_id, title, marks) VALUES
-- (1, 'Online Voting System', 94),
-- (2, 'Library Mobile App', 86),
-- (3, 'Employee Management System', 90),
-- (4, 'Bus Reservation System', 81),
-- (5, 'Hotel Booking Website', 88),
-- (6, 'AI Resume Analyzer', 97),
-- (7, 'Weather Dashboard', 84),
-- (8, 'College ERP System', 89),
-- (1, 'Expense Tracker Mobile App', 92),
-- (3, 'Blockchain Voting System', 95);

-- select 
-- *
-- from projects;



--  need to select student whose marks >= avg
-- select 
--  s.student_id  as id ,
--  s.name as name ,
--  e.score as score 
-- from students as s Inner join exam_scores as e
-- on  s.student_id = e.student_id
-- where score >= (
--     select avg(score) as Avg_score from exam_scores
-- );


--  "Select student name, branch, total score, and total attempts"
select 
    s.student_id  as id ,
    s.name as name ,
    s.branch as branch ,
 sum(e.score) as total_score, count(e.student_id) as total_attempts
from students as s 
inner join exam_scores as e
on s.student_id = e.student_id 
group by
 s.student_id,
 s.name,
 s.branch
order by sum(e.score);


