--Q1
create function extmonth(@tdate date)
returns varchar(10)
begin
return datename(month, @tdate)
end

select dbo.extmonth('1-1-2002')

--Q2
create function returnVals(@int1 int, @int2 int)
returns @t table(value int)
begin
while @int1 <= @int2
	begin
	insert into @t values(@int1)
	set @int1 +=1
	end

return
end

select * from returnVals(10,20)

--Q3
create function getDeptName(@sid int)
returns table
return (
select d.Dept_Name, s.St_Fname+' '+s.St_Lname as SName
from Student s join Department d
on s.Dept_Id=d.Dept_Id and s.St_Id=@sid
)

select * from getDeptName(9)

--Q4
create function GetName(@sid int)
returns varchar(50)
begin
declare @Fname nvarchar(50)
declare @Lname nchar(10)
declare @msg varchar(50)
select @Fname = St_Fname, @Lname = St_Lname
from Student where St_Id=@sid
if @Fname is null and @Lname is null
	set @msg = 'First name & last name are null'
else if @Fname is null 
	set @msg = 'first name is null'
else if @Lname is null 
	set @msg = 'last name is null'
else
	set @msg = 'First name & last name are not null'

return @msg
end

select dbo.GetName(12)
select dbo.GetName(13)
select dbo.GetName(14)

--Q5
create function getMgrInfo(@Mgrid int)
returns table
return(
select d.Dept_Name, i.Ins_Name, D.Manager_hiredate
from Department d join Instructor i
on d.Dept_Manager=i.Ins_Id and d.Dept_Manager=@Mgrid
)

select * from getMgrInfo(11)
select * from getMgrInfo(8)
select * from getMgrInfo(9)

--Q6
create function getSName(@str varchar(20))
returns @t table(Name varchar(50))
begin
if @str = 'first name'
	insert into @t select isnull(St_Fname, 'null')
	from Student
else if @str = 'last name'
	insert into @t select isnull(St_Lname, 'null')
	from Student
else if @str = 'full name'
	insert into @t select St_Fname+' '+St_Lname
	from Student
else
	insert into @t select null
	from Student
return
end

select * from getSName('first name')
select * from getSName('last name')
select * from getSName('full name')
select * from getSName('full')

--Q7
select St_Id, SUBSTRING(St_Fname, 1, len(St_Fname)-1)
from Student

--Q8
--if to remove the whole record
delete from Stud_Course
where St_Id in 
(select s.St_Id
from Department d, Student s, Stud_Course sc
where d.Dept_Id=s.Dept_Id and sc.St_Id=s.St_Id
and d.Dept_Name='SD')

--if to set the grade to 0
Update Stud_Course
set Grade=0
where St_Id in 
(select s.St_Id
from Department d, Student s, Stud_Course sc
where d.Dept_Id=s.Dept_Id and sc.St_Id=s.St_Id
and d.Dept_Name='SD')

--Q9
--Next Lecture

--Q10
/*
Try to Create Login Named(ITIStud) who can access Only student and
Course tablesfrom ITI DB then allow him to select and insert data into
tables and deny Delete and update
*/