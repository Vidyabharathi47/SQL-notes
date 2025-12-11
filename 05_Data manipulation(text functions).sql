--------------6. UPPER /LOWER-----------
select*,upper(city) as upper_table,lower(city) as lower_table from students;--------have both the upper and lower case for all the text
-----problem ------if u don't know in which case u have the city text in ur dataset---
----------then u have convert it into lower or upper case-------
select * from students where upper(city) = 'CUDDALORE';
select * from students where lower(city) = 'cuddalore';

---------------7. Sustring - to Split Part of the String/Text----------------

--SYNTAX(2 ways)
----1)--SUBSTRING(text FROM start_position FOR length)-------
----2)--SUBSTRING(text,start_position,length)
---by using (2)_______
select id, substring(id, 3,6)from students;----------here text = column name(id),start_position = from where u want(from 3 letter),(optional) length=from where u need to stop(till 6 th letter)-------
select id, substring(id, 2)from students;
select id, substring(id, 3)from students;


--here we don,t have a specific table for this column (+91-9876543210)so in table name we have to the whole text---
select '+91-9876543210'as phone_no ;---only phone number
select ('+91-9876543210'),substring('+91-9876543210',5)as only_number;
select ('+91-9876543210'),substring('+91-9876543210',1,3)as country_code;

-----------8.Length------------
-----to get how many letters are there-----
select city ,length(city)from students;

----------not having specific table-------
select length('Vidya Bharathi'),'Vidya Bharathi';

-----9.TRIM---- removes leading and trailing space
select * from students order by name;

select name,length(name),trim(name),length(trim(name)) from students order by name;

----------lets name them!!!!!!!!------
-----------left trim  =before,right trim = after--------
select name,ltrim(name)as left_trim ,rtrim(name)as right_trim,btrim(name)as both_trim from students order by name;

-----------------10.POSITION--------
-------syntax--------position('Substring' IN 'String')----

select id,position('S' in id)from students;
----applied in substring------
select id,substring(id,position('S' in id),3)from students;


-------11.PADDING-------To append a fixed number of characters--------
--syntax for left padding--LPAD(text,desired_length,'fill_char')------
---------same for right padding------

select id,Lpad(id,10,'0')from students;-----left padding------------
select id,Rpad(id,10,'#')from students;----right padding---------
