create database student_db;

use student_db;
create table student_performance(
student_id int primary key,
name varchar(30),
course varchar(50),
score int,
attendence int,
mentor varchar(30),
join_date date,
city varchar(30)
);

insert into student_performance (student_id ,name,course,score,attendence,mentor,join_date,city)
values 
(101,'Aarav Mehta','Data Science',88,92,'Dr.Sharma','2023-06-12','Mumbai'),
(102,'Riya Singh','Data Science',76,85,'Dr.Sharma','2023-07-01','Delhi'),
(103,'Kabir Khanna','Python',91,96,'Ms.Nair','2023-06-20','Mumbai'),
(104,'Tanvi Patel','SQL',84,89,'Mr.Iyer','2023-05-30','Bengaluru'),
(105,'Ayesha Khan','Python',67,81,'Ms.Nair','2023-07-10','Hyderabad'),
(106,'Dev Sharma','SQL',73,78,'Mr.Iyer','2023-05-28','Pune'),
(107,'Arjun Verma','Tableau',95,98,'Ms.Kapoor','2023-06-15','Delhi'),
(108,'Meera Pillai','Tableau',82,87,'Ms.Kapoor','2023-06-18','Kochi'),
(109,'Nikhil Rao','Data Science',79,82,'Dr.Sharma','2023-07-05','Chennai'),
(110,'Priya Dessai','SQL',92,94,'Mr.Iyer','2023-05-27','Bengaluru'),
(111,'Siddarth Jain','Python',85,90,'Ms.Nair','2023-07-02','Mumbai'),
(112,'Sneha Kulkarni','Tableau',74,83,'Ms.Kapoor','2023-06-10','Pune'),
(113,'Rohan Gupta','SQL',89,91,'Mr.Iyer','2023-05-25','Delhi'),
(114,'Ishita Joshi','Data Science',93,97,'Dr.Sharma','2023-06-25','Bengaluru'),
(115,'Yuvraj Rao','Python',71,84,'Ms.Nair','2023-07-12','Hyderabad');

select * from student_performance;

-- Question 1 : Create a ranking of students based on score (highest first).

select * , rank() over(order by score desc) as rank_position
from student_performance;

-- Question 2 : Show each student's score and the previous student’s score (based on score order).
SELECT 
    student_id,
    name,
    score,
    LAG(score) OVER (ORDER BY score DESC) AS previous_score
FROM 
    Student_Performance;
    
    -- Question 3 : Convert all student names to uppercase and extract the month name from join_date
    
select upper(name),
monthname(join_date) as join_month
from student_performance;

-- Question 4 : Show each student's name and the next student’s attendance (ordered by attendance).

select student_id,
name,
attendence,
lead(attendence) over(order by attendence asc) as next_attendence
from student_performance;

-- Question 5 : Assign students into 4 performance groups using NTILE().

SELECT 
    student_id,
    name,
    course,
    score,
    NTILE(4) OVER (ORDER BY score DESC) AS performance_group
FROM 
    Student_Performance;
    
    -- Question 6 : For each course, assign a row number based on attendance (highest first).
    
    SELECT 
    course,
    student_id,
    name,
    attendence,
    ROW_NUMBER() OVER (PARTITION BY course ORDER BY attendence DESC) AS row_num
FROM 
    Student_Performance;
    
    /* Question 7 : Calculate the number of days each student has been enrolled (from join_date to today).
(Assume current date = '2025-01-01')*/

SELECT 
    student_id,
    name,
    join_date,
    DATEDIFF('2025-01-01', join_date) AS days_enrolled
FROM 
    Student_Performance;
    
    -- Question 8 : Format join_date as “Month Year” (e.g., “June 2023”).
    
select name,
join_date,
date_format(join_date, '%M %Y') as formatted_date
from student_performance;

-- Question 9 : Replace the city ‘Mumbai’ with ‘MUM’ for display purposes.

select * ,
replace(city,'Mumbai','MUM') as display_city
from student_performance;

-- Question 10 : For each course, find the highest score using FIRST_VALUE().

SELECT 
    course,
    name,
    score,
    FIRST_VALUE(score) OVER (PARTITION BY course ORDER BY score desc) AS highest_score
FROM 
    Student_Performance;




















