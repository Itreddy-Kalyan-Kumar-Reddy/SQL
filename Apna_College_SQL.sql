create database College;
use college;
create table Student(
stu_id int primary key,
stu_name varchar(50),
stu_age int not null
);

Insert into student values
(1,"Kumar",23),
(2,"Raj",25),
(3,"Raja",32);

select * from student;

CREATE DATABASE TEMP;
CREATE DATABASE IF NOT exists TEMP2;

drop database college;
DROP database TEMP;
DROP DATABASE IF EXISTS TEMP2;

show databases;
show tables;

drop table student;

CREATE table student (
	rollno int primary key,
    name varchar(50)
);

insert into student
(rollno, name)
values
(1,"Karan"),
(2,"Ram");

select * from student;

create table temp1(id int unique);

insert into temp1 value(101);
insert into temp1 value(101);

select * from temp1;

drop table temp1;

create table temp1(
id int,
name varchar(50),
age int,
city varchar(20),
primary key (id,name)
);

create table emp(id int, salary int default 25000);

insert into emp (id) values (101),(203);

insert into emp values(203,45000),(302,50000);

select * from emp;
 
drop database college;
-----------------------------------------------------------------------------------------------------------


CREATE DATABASE college;
use college;

create table student(
rollno int primary key,
name varchar(50),
marks int not null,
grade varchar(1),
city varchar(20)
);

insert into student values
(101,"anil",78,"C","Pune"),
(102,"bhumika",93,"A","Mumbai"),
(103,"Chetan", 85,"B","Mumbai"),
(104,"dhruv",96,"A","Delhi"),
(105,"Faran",32,"F","Delhi");

select name,marks from student;
select * from student;
select distinct(city) from student;
select * from student where marks > 80;
select * from student where city = "Mumbai";
select * from student where marks > 80 and city = "Mumbai";
-- Arithamatic Operators
select * from student where marks+10 > 100;
select * from student where marks-10 > 80;
select * from student where marks*2 > 100;
select * from student where marks/2 > 20;
select * from student where marks%2 > 0;
-- Comparison Oprators
select * from student where marks = 93;
select * from student where marks != 93;
select * from student where marks > 20;
select * from student where marks < 50;
select * from student where marks >= 50;
select * from student where marks <= 50;
-- Logical Operators
select * from student where marks >= 50 and city = "Delhi";
select * from student where marks >= 50 or city = "Mumbai";
select * from student where marks > 50;
select * from student where marks between 50 and 90;
select * from student where city in ("Mumbai","Delhi");
select * from student where city not in ("Mumbai","Delhi");
select * from student where marks > 50 limit 2;
-- Order by Cluase
select * from student order by marks asc;
select * from student order by marks desc limit 3;
-- Agrigate Functions
select sum(marks) from student;
select max(marks) from student;
select min(marks) from student;
select avg(marks) from student;
select count(name) from student;
-- Group by Cluase
select city from student group by city;
select city, count(rollno) from student group by city;
select grade, count(rollno) from student group by grade;
select grade,avg(marks), count(rollno) from student group by grade;
select city,avg(marks), count(rollno) from student group by city;
-- Write the quary to find the avg marks in each city in acending order
select city, avg(marks) as Avg_Marks from student group by city order by avg_marks asc;
select city, avg(marks) as Avg_Marks from student group by city order by avg_marks desc;

-- Practice Qs
use college;
create table payment(customer_id int, customer varchar(50), mode varchar(50), city varchar(50));
insert into payment values
(101,"Olivia Barrett","Netbanking","Portland"),
(102,"Ethan Sinclair","Credit Card","Miami"),
(103,"Maya Hernandez","Credit Card","Seattle"),
(104,"Liam Donovan","Netbanking","Denver"),
(105,"Sophia Nguyen","Credit Card","New Orleans"),
(106,"Caleb Foster","Debit Card","Minneapolis"),
(107,"Ava Patel","Debit Card","Phoenix"),
(108,"Lucas Carter","NetbankinG","Boston"),
(109,"Isabella Martinez","Netbanking","Nashville"),
(110,"Jackson Brooks","Credit Card","Boston");

select * from payment;
drop table payment;

-- For the given table, find the total payment according to each payment method.
select mode,count(mode) as total_payment from payment group by mode;

select grade,count(rollno) from student group by grade order by grade;

-- Having Cluase
select count(name), city
from student
group by city
having max(marks) > 90; -- takes all count and show if the condition is satisfied

select count(name), city from student where marks > 90 group by city; -- This takes only one value based on condition

-- General Order
select city,count(rollno),marks from student group by city,marks having max(marks) > 70;
select * from student;
select city,marks
from student
where grade = "O"
group by city,marks
having max(marks) > 80
order by city desc;

-- Table ralated Queries
-- Update Command
update student set grade= "O" where grade = "A";
set sql_safe_updates = 0;
set sql_safe_updates = 1;
update student set marks = 85 where rollno = 105;
update student set grade = "B" where marks between 80 and 90;
-- if the marks need to add as 1 mark
update student set marks = marks+1;
update student set marks = 12 where rollno = 105;
update student set grade = "F" where marks < 35;
select * from student;

-- Delete Command
delete from student where student.marks < 30;


use college;
create table dept (
	id int primary key,
    name varchar(50)
);

insert into dept values
(101,"English"),
(102,"Telugu"),
(103,"Hindi");

select * from dept;

create table teacher(
	id int primary key,
    name varchar(50),
    dept_id int,
    foreign key (dept_id) references dept(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

insert into teacher values
(1,"Adam",101),
(2,"Ram",102),
(3,"Eva",101),
(4,"Kuamr",103),
(5,"Raj",102);

select * from teacher;

update dept
set id = 105
where id = 102;

-- Alter Queries
alter table student add column age int; -- column add
select * from student;
alter table student drop column age; -- column drop
alter table student rename student_details;
show tables;
alter table student_details rename student; -- table rename
alter table student change column name student_name varchar(50);-- column rename
alter table student add column age int not null default 18; -- column add
alter table student modify age varchar(2); -- modify data type
alter table student drop column age; -- drop column
-- Truncate Queiry
truncate table student; -- remove the data in the table 

-- JOINS

Create database College_test;
use college_test;
drop table student;
create table student(id int primary key, name varchar(50));
insert into student values
(101,"adam"),
(102,"bob"),
(103,"casey");
create table course(id int primary key, course varchar(50));
insert into course values
(102,"English"),
(103,"math"),
(104,"science"),
(105,"computer science");

-- Inner join
select * from student inner join course where student.id = course.id;
select name from course c inner join student s where s.id = c.id;

-- Left Join
select * from student s left join course c on s.id = c.id;
select * from course c left join student s on c.id = s.id;
select * from course c left join student s on c.id = s.id order by c.id desc;

-- Right Join
select * from student s right join course c on s.id = c.id;
select * from course c right join student s on c.id = s.id;
select * from course c right join student s on c.id = s.id order by c.id desc;

-- Full join
select * from student s left join course c on s.id = c.id
union
select * from student s right join course c on s.id = c.id;

-- Exclusive join
select * from student s left join course c on s.id = c.id where c.id is null; -- To get the student details
select * from student s right join course c on s.id = c.id where s.id is null; -- To get the course details
select * from student s right join course c on s.id = c.id where s.id is not null; -- To ge the comman data
select * from student s left join course c on s.id = c.id where c.id is not null; -- to get the common data

-- Self join
select s1.name as manager_name, s2.name from student as s1 join student as s2 where s1.id = s2.id;
create table employee(id int primary key, name varchar(50), manager_id int);

insert into employee values
(101,"name",103),
(102,"bob",104),
(103,"casey",null),
(104,"donald",103);
select * from employee;
select e1.name as manager_name,e2.name as employee_names from employee e1 join employee e2 on e1.id = e2.manager_id;

-- Union
select name from dept
union -- This prints unique values
select name from teacher;
select name from dept
union all -- This prints all values
select name from teacher;

-- Sub Quiries
select avg(marks) as avg_marks 
from student;
select student_name 
from student 
where marks > 76.8000;

select student_name ,marks
from student 
where marks > (
	select avg(marks) from student
);

select rollno from student where (rollno%2=0);

select student_name from student where (rollno%2=0);

select rollno, student_name from student 
where rollno in
(
	select rollno from student where (rollno%2=0)
);

select * from student;

select * from student where city = "Delhi";

select max(marks) from (select * from student where city = "Delhi") as temp; -- sub quariy using from
select max(marks) from student where city = "Delhi";

select (select max(marks) from student) as max_marks, student_name from student;

-- Views
create view view1 as select rollno,name,marks, grade from student;
select * from view1;
select * from view1 where marks > 80;
