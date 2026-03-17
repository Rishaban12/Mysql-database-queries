--  show character set;

show databases;

create database begin;

drop database begin;

use rishab;
show tables;

create table Marksheet(
Student_Roll_no int primary key,
 Student_Name varchar(30),
 Tamil int,
 English int,
 Maths int, 
 Science int,
 Social_Science int,
 Total_Marks int);

describe Marksheet;

alter table Marksheet add grade char(1);

insert into Marksheet values(1,"Rishaban",90,90,90,90,90,450,"A"),
(2,"Tamil",80,80,80,80,80,400,"B"),
(3,"Bala",70,70,70,70,70,350,"C"),
(4,"yokesh",95,95,95,95,95,475,"O"),
(5,"Harish",90,90,90,90,90,450,"A");

select * from Marksheet;

select Student_name,Total_Marks from Marksheet;