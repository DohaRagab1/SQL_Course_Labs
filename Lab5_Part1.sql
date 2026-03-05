--Q1
select count(St_Id)
from Student
where St_Age is not null

--Q2
select distinct Ins_Name
from Instructor

--Q3
select s.St_Id, s.St_Fname+' '+s.St_Lname as SName, d.Dept_Name
from Student s join Department d
on s.Dept_Id=d.Dept_Id and s.St_Id is null

--Q4
select i.Ins_Name, d.Dept_Name
from Instructor i left outer join Department d
on i.Dept_Id=d.Dept_Id

--Q5
select s.St_Fname+' '+s.St_Lname as SName, c.Crs_Name
from Student s, Course c, Stud_Course sc
where s.St_Id=sc.St_Id and sc.Crs_Id=c.Crs_Id
and sc.Grade is not null

--Q6
select t.Top_Name, count(t.Top_Id)
from Topic t join Course c
on t.Top_Id=c.Top_Id
group by t.Top_Name

--Q7
select min(salary), max(salary)
from Instructor
--all salaries are null
select *
from Instructor

--Q8
select *
from Instructor
where Salary<(
select avg(Salary)
from Instructor)

--Q9
select d.Dept_Name
from Department d join Instructor i
on d.Dept_Id=i.Dept_Id and i.Salary=(
select min(Salary)
from Instructor)

--Q10
select top(2) Salary
from Instructor
order by Salary desc

--Q11
select Ins_Name, coalesce(salary, 1)
from Instructor

select Ins_Name, coalesce(convert(varchar,salary), 'bonus')
from Instructor

--Q12
select avg(Salary)
from Instructor

--Q13
select s1.St_Fname as StudentName, s2.*
from Student s1 join Student s2
on s1.St_super=s2.St_Id

--Q14
select *, row_number() over(partition by dept_id order by salary desc) as Rno
from Instructor

select i.Salary, d.Dept_Id, d.Dept_Name
from
(select *, row_number() over(partition by dept_id order by salary desc) as Rno
from Instructor) i
join Department d
on d.Dept_Id=i.Dept_Id
where i.Rno <3

--Q15
select top(1)*
from Department d join Student s
on d.Dept_Id=s.Dept_Id
order by NEWID()