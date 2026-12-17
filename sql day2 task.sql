CREATE DATABASE Day2_Practice;
USE Day2_Practice;
CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);
INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);
SELECT * FROM Students;
select distinct Department from Students;
select * from Students order by Age;
select Name,Marks from Students order by Marks desc;
select * from Students limit 3;
select Name from Students where Age>18;
select count(*) from Students group by Department;
select count(Department) from Students group by Department having count(*)>1;
select count(*) from Students;
select sum(Marks) from Students;
select avg(Marks) from Students;
select max(Marks) from Students;
select min(Marks) from Students;
select max(Marks),min(Marks) from Students;
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);
CREATE TABLE StudentDetails (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
insert into Departments values(1,"CSE"),(2,"ECE"),(3,"IT");
insert into StudentDetails values(106,"Kartik",1),(107,"Meena",2),(108,"Suresh",3);
select Department,avg(Marks) from Students group by Department having avg(Marks)>80;
insert into StudentDetails values(106,"Arjun",1);
insert into StudentDetails values (204, 'Ananya', 99);

