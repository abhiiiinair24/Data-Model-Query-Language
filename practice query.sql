select*
from course;
select*
from department;
select*
from instructor;
select*
from classroom;

select title
from course
where dept_name= 'Biology' and credits=3 ;

select max(salary)
from instructor; 

select name
from instructor
where dept_name= 'Biology';