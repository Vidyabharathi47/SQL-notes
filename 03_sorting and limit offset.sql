------------------SORTING-----------------------
---order by----
---single column---
select * from students order by age;

select * from students order by name;

select * from students order by area;

-----multiple column---------
select * from students order by age,name;   -----first it sort age then name-----

select * from students order by name,age;   -----first it sort name then age-----

-----------by column position----
select * from students order by 3; ---here 3=age---


select name,city,age from students order by 1;----here 1= name,2=city,3=age-----


--------------by ascending and descending------------
select * from students order by age asc; -------ascending----

select * from students order by age desc;


-------------null values------
----------null value first in descending----
--------------null value last in ascending---------
select * from students order by age desc nulls last; ----null last----

select * from students order by age asc nulls first; ----null first----


-------------alias---(naming or renaming a specific column)---------
-------------student with longest course duration first---- 
select name as students_name,(completed-joined)as courses_duration from students
order by courses_duration desc;

------------eldest student----
select name,age as eldest_student from students order by age desc;


------------------limits and offset--------------------
---------------------LIMIT-------
---control number of rows--------
select * from students order by age limit 10;


------top 5 youngest students-----
select * from students order by age asc limit 5;

-----------top 5 eldest students-----
select * from students order by age desc nulls last limit 5;

-------------OFFSET---------
-------skip a specific number of rows from the beginning------
select * from students  order by id limit 10 offset 3;






