--Q1
create view v1
as
select s.St_Fname+' '+s.St_Lname as SName, c.Crs_Name
from Stud_Course sc, Course c, Student s
where sc.St_Id=s.St_Id and sc.Crs_Id=c.Crs_Id
and sc.Grade>50

select * from v1

--Q2
create view v2
with encryption
as
select i.Ins_Name, t.Top_Name
from Instructor i, Ins_Course ic, Course c, Topic t, Department d
where i.Ins_Id=ic.Ins_Id and ic.Crs_Id=c.Crs_Id
and d.Dept_Manager = i.Ins_Id and c.Top_Id=t.Top_Id

select * from v2

--Q3
create view v3
as
select i.Ins_Name, d.Dept_Name
from Instructor i, Department d
where i.Dept_Id=d.Dept_Id and d.Dept_Name in ('SD','Java')

select * from v3

--Q4
create view v4
as
select *
from Student
where St_Address in ('Alex','Cairo')
with check option

select * from v4

Update V4 set St_Address='tanta'
Where St_Address='alex'

--Q5
Use Company_SD
create view v5
as
select p.Pname, count(e.SSN) as cnt
from Project p, Works_for w, Employee e
where w.Pno=p.Pnumber and e.SSN=w.ESSn
group by p.Pname

select * from v5

--Q6
create schema Company
alter schema Company transfer departments
create schema HR
alter schema HR transfer Employee

--Q7
use ITI
create clustered index i1
on Department(Manager_hiredate)

create index i1
on Department(Manager_hiredate)
select * from Department
--Can't create 2 clustered indexex in the same table
--It's created non-clustered index

--Q8
create unique index i2
on Student(St_Age)
--it gave error as duplicate values found for this column
--After editing the values manually
create unique index i2
on Student(St_Age)
select * from Student

--Q9
use Company_SD

declare c1 cursor
for select Salary from HR.Employee
for update
declare @sal int
open c1
fetch c1 into @sal
while @@FETCH_STATUS=0
	begin
	if @sal<3000
	update HR.Employee
	set salary = @sal *1.3
	where current of c1
	else if @sal>=3000
	update HR.Employee
	set salary =@sal*1.2
	where current of c1
	fetch c1 into @sal
	end
close c1
deallocate c1

select * from HR.Employee

--Q10
use ITI

declare c1 cursor
for
select d.Dept_Name, i.Ins_Name
from Department d, Instructor i
where d.Dept_Manager=i.Ins_Id
for read only
declare @dName nvarchar(50), @iName nvarchar(50)
open c1
fetch c1 into @dName, @iName
while @@FETCH_STATUS=0
	begin
	select @dName as 'DeptName', @iName as 'InsName'
	fetch c1 into @dName, @iName
	end
close c1
deallocate c1

--Q11
declare c1 cursor
for select Ins_Name from Instructor
for read only
declare @Name varchar(50), @allName varchar(max)
open c1
fetch c1 into @Name
while @@FETCH_STATUS=0
	begin
	set @allName=concat(@allName,',', @Name)
	fetch c1 into @Name
	end
	select @allName
close c1
deallocate c1

--Q12
--ITI Script
--except v2 as it was encrypted

