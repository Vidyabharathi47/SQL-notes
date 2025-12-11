----equal to----
select * from students
where city = 'Panruti';

----not equal to-----
select * from courses
where name != 'Dart';

select * from payments
where courses_id <> '22C15';

select * from students
where not  city = 'Neyveli';

---greater or equal to 
select age from students
where age < 18 order by name ;

select age from students
where age <= 18 order by age;

---- lesser than or equal to 
select age from students
where age > 20 order by name ;

select age from students
where age <= 20 order by age;

----by using double quotation---
--here i changes the case in student table fron small s to capital s---
select * from "Students";


--then i have changes the payment table in thant i havee changes the fees column to total fees ---
select "total fees" from payments;

--between---
select area,age from students
where age between 21 and 23 order by age ;


--in--
select name,age,area from students
where age in (18,19,20,21)order by age;


--is null---
---only age---
select * from students
where age is null;

--only area---
select * from students
where area is null;

----not having null values in table-----
select * from students
where not area is null;

----having all the null values in the table----
select * from students
where not (students is not null);


--- having no niull value----
select * from students
where not (students is null);


-----logical operator--
--Logical and--
---want to satisfied all the condition----
select * from students
where age <18 and city = 'Pondicherry';



---logical or---
--- either satisfies this or that---
select * from students 
where area ='Vella Gate' or city = 'Neyveli';

---combinatio of OR and And
----give first priotize to And----
--here i want to select students from chidambaram or pondicherry at age 18---
----here i use bracket to first check that then the and condition---
select * from students 
where (city ='Chidambaram' or city = 'Pondicherry') and age=18;


