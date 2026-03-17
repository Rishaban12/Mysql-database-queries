show databases;

create database employee;

drop database employee;

use employee;
show tables;

create table Emp(
empId tinyInt primary key ,
empName varchar(30) not null ,
salary smallInt not null );

describe Emp;

INSERT INTO Emp  VALUES
(1, 'Ramesh', 25000),
(2, 'Suresh', 22000),
(3, 'Mahesh', 18000),
(4, 'Priya', 27000),
(5, 'Kavya', 30000),
(6, 'Manoj', 21000),
(7, 'Meena', 19500),
(8, 'Arjun', 28000),
(9, 'Karthik', 26000),
(10, 'Deepak', 17500),
(11, 'Swathi', 23000),
(12, 'Nisha', 24000),
(13, 'Harish', 32000),
(14, 'Varun', 15000),
(15, 'Anitha', 20000),
(16, 'Rohit', 18500),
(17, 'Divya', 21000),
(18, 'Shankar', 27500),
(19, 'Gayathri', 29000),
(20, 'Vikram', 30500);

select * from Emp;

select EmpName, salary 
from Emp;

select avg(salary) 
from Emp;

select max(salary) as MAX, min(salary) as MIN 
from Emp;

select max(salary) 
from Emp 
where salary <(select max(salary) from Emp);

select salary 
from Emp
order by salary desc
limit 1 offset 4;

select max(salary) 
from Emp 
where salary not in(select max(salary) from Emp);

select distinct(salary) 
from Emp;

select count(distinct (salary)) 
from Emp;

select count(salary) 
from Emp
where salary>30000;

alter table Emp
add column noOfWorkingDays tinyInt check (noOfWorkingDays >=0 and noOfWorkingDays<=30);

UPDATE Emp SET noOfWorkingDays = 26 WHERE empId = 1;
UPDATE Emp SET noOfWorkingDays = 25 WHERE empId = 2;
UPDATE Emp SET noOfWorkingDays = 24 WHERE empId = 3;
UPDATE Emp SET noOfWorkingDays = 27 WHERE empId = 4;
UPDATE Emp SET noOfWorkingDays = 26 WHERE empId = 5;
UPDATE Emp SET noOfWorkingDays = 22 WHERE empId = 6;
UPDATE Emp SET noOfWorkingDays = 23 WHERE empId = 7;
UPDATE Emp SET noOfWorkingDays = 25 WHERE empId = 8;
UPDATE Emp SET noOfWorkingDays = 27 WHERE empId = 9;
UPDATE Emp SET noOfWorkingDays = 21 WHERE empId = 10;
UPDATE Emp SET noOfWorkingDays = 26 WHERE empId = 11;
UPDATE Emp SET noOfWorkingDays = 24 WHERE empId = 12;
UPDATE Emp SET noOfWorkingDays = 28 WHERE empId = 13;
UPDATE Emp SET noOfWorkingDays = 20 WHERE empId = 14;
UPDATE Emp SET noOfWorkingDays = 23 WHERE empId = 15;
UPDATE Emp SET noOfWorkingDays = 22 WHERE empId = 16;
UPDATE Emp SET noOfWorkingDays = 25 WHERE empId = 17;
UPDATE Emp SET noOfWorkingDays = 26 WHERE empId = 18;
UPDATE Emp SET noOfWorkingDays = 27 WHERE empId = 19;
UPDATE Emp SET noOfWorkingDays = 24 WHERE empId = 20;

select * from Emp;

Alter table Emp
modify column noOfWorkingDays smallint;

alter table Emp
drop column daysOfWorking;

drop table Emp;

select * from Emp
where salary between 21000 and 30000;

select * from Emp
order by salary asc;

update Emp
set salary=18000
where salary=17500;

select * from Emp
where salary <> 18000;

select * from Emp
where salary in(18000);

select * from Emp
where empName like 'r%';

select *
from Emp
where salary in(
  select salary from (
  select distinct salary
  from Emp
  order by salary desc
  limit 3)as top3
);

select empName, noOfWorkingDays
from Emp
where noOfWorkingDays >(select avg(noOfWorkingDays) from Emp);

select empName 
from Emp
where salary>(select avg(salary) from Emp);

select empName
from Emp
where salary=(select min(salary) from Emp);

select empName
from Emp
where salary=(select max(salary) from Emp);

select * from Emp
order by salary desc
limit 3;

select empName 
from Emp
where salary>(select salary from Emp where empName ='ramesh');

select empName
from Emp
where salary=(select salary from Emp 
order by salary desc
limit 1 offset 2); 

select empName
from Emp
where noOfWorkingDays=(select max(noOfWorkingDays) 
from Emp);

select empName
from Emp
where noOfWorkingDays in (select distinct(noOfWorkingDays) from Emp);

select empName
from Emp
where salary > (select noOfWorkingDays
from Emp
where noOfWorkingDays in (select min(noOfWorkingDays)from Emp));

select empName
from Emp
order by salary asc
limit 15 offset 6;

select empName
from Emp
where salary not in (select salary 
from(select salary
from Emp
order by salary asc
limit 5 offset 1)as s);

select empName
from Emp
where salary>25000 and noOfWorkingDays not in
(select noOfWorkingDays
 from Emp
 group by noOfWorkingDays
 having count(*)>1
 );

truncate table Emp;




