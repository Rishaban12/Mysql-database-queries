show databases;

create database begin;

drop database begin;

use rishab;
show tables;

create table Marksheet(
Student_Roll_no int primary key,
 Student_Name varchar(30),
 Tamil tinyInt,
 English  tinyInt,
 Maths  tinyInt, 
 Science tinyInt,
 Social_Science tinyInt,
 Total_Marks smallInt);

describe Marksheet;

alter table Marksheet add grade char(1);

insert into Marksheet values(1,"Rishaban",90,90,90,90,90,450,"A"),
(2,"Tamil",80,80,80,80,80,400,"B"),
(3,"Bala",70,70,70,70,70,350,"C"),
(4,"yokesh",95,95,95,95,95,475,"O"),
(5,"Harish",90,90,90,90,90,450,"A");

select * from Marksheet;

select Student_name,Total_Marks from Marksheet;

select Student_name, Tamil,English,Tamil+English as Total from Marksheet;

select avg(Tamil), avg(English) from Marksheet;

select max(Maths) from Marksheet;

select min(Maths) from Marksheet;

select Student_name, Tamil, English, Maths,Science ,Socia	l_Science from Marksheet where Tamil>70 and English>70 and Maths>70 and Science>70 and Social_Science>90;

select sum(Tamil) as total from Marksheet;

select min(Maths) from Marksheet where Student_name="Rishaban";

select avg(Tamil+English+Maths+Science+Social_Science) from Marksheet where Student_name="Harish";

select Student_name from Marksheet where Total_Marks=(select max(Total_Marks) from Marksheet);

select * from Marksheet order by Student_name desc;

select * from Marksheet limit 1 offset 2;

select * from Marksheet where Student_name like "r%";

select * from Marksheet where Maths Between 90 and 100;

select * from Marksheet where Maths in(90);

delete from Marksheet where Maths<75;

select * from Marksheet;

update Marksheet set Maths=100 where Maths=90; 

select * from Marksheet where Maths=100;

SELECT * FROM Marksheet WHERE Maths IS NULL;

select distinct Total_Marks from Marksheet;

select count(distinct Total_Marks) from Marksheet;

select * from Marksheet where Total_Marks <> 490;


