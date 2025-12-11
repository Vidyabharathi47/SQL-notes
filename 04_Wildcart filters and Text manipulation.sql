-------------------wildcard Filter-----------------------
---1)like-----------------
--percentage %---(Zero or more character)----
select*from students
where city like 'Ch%';

select*from students
where city like 'C%e';

----------------underscore----------------
-----------exactly one character---------

select*from students
where name like '_______';

select*from students
where name like '____';

select*from students
where name like 'Jay___';

-------------------i like----------(case Insensitive)
select*from students
where name ilike 'jay___';

select*from students
where name ilike 'a_i%';

--------------------------Similar to---------------
----[]Any single character in a set----------------

select*from students
where name similar to '[VYRSDTY]%';


select*from students
where name similar to '%[a,d,r,f]';

--------------------------(|)matching Pattern------

select*from students
where name similar to '(Ap|Ja|Ra)%';

---------------------------data manipulation---------------------
--------------------text manipulation------
--1) Concatenate function---to continue  multiple text------
select concat ('Hello!',' ','Vidya');


select *,concat(name,':',area,'-',city)from students;


-----------2) Concate with separtor--------
select *, concat_ws(' ',name,city,area) from students;-- a common seperator ---in beginning---

-------------3).Concatenate symbol ||
select *,name||':'|| city||'-'||area as "name:city-area" from students;


----------------------4) Format String------------
-----------information : Rian Chidambaram age

select id,name,city,age,format('information; %s %s %s',name,city,age) from students;

select id,name,city,age,format('information; %s %I %s',name,city,age) from students

select id,name,city,age,format('information; %L %s %s',name,city,age) from students;

-----------Coalesce - Bring first not null value
select id,name,city,age,format('information: %s %s %I',name,city,coalesce(age,0)) from students; 

select area,coalesce(area,'Area not mentioned') from students;

--------5).To_char---------TO_CHAR(value,format_text)--------

select*,to_char(joined ,'DD/MM/YYYY')from students;
select*,to_char(joined ,'YY/mm/dd')from students;
select *, to_char(joined, 'DD/MM/YYYY') from students;
select joined, to_char(joined, 'YY/MM/DD') from students;
select joined, to_char(joined, 'Month DD, YYYY') from students;
select to_char(1234.5678, '9999.99');
select to_char(45900, '99G999'); -- 45,900
select *, to_char(salary, '99G999') from employees;
select Joined, to_char(joined, 'Month') from students;
select Joined, to_char(joined, 'Mon') from students;
select Joined, to_char(joined, 'MM') from students;
select Joined, to_char(joined, 'Day') from students;
select Joined, to_char(joined, 'Dy') from students;
select Joined, to_char(joined, 'DD') from students;
select Joined, to_char(joined, 'YY') from students;

















