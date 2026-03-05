--Q1
create proc CountPerDept As
select d.dept_Name, count(*) as cnt
from Student s join Department d
on s.Dept_Id=d.Dept_Id
group by d.Dept_Id, d.dept_Name

CountPerDept

--Q2
use Company_SD

create proc cntEmp As
begin
declare @cnt int
select @cnt=count(*) from Works_for where Pno=100
if @cnt >3
	select 'The number of employees in the project p1 is 3 or more'
else
	begin
		select 'The following employees work for the project p1'
		select e.Fname, e.Lname
		from HR.Employee e join Works_for w
		on e.SSN=w.ESSn and w.Pno=100
	end
end

cntEmp

--Q3
create proc replaceEmps @oldN int, @newN int, @Pnum int As
update Works_for
set ESSn = @newN
where Pno=@Pnum and ESSn=@oldN

--in order not to manipulate data, I replaced with same SSN
replaceEmps 112233,112233,100

--Q4
--after adding the budget column and inserting values for it
select * from Company.Project
--creating the audit table
create table auditTable(
projectNo int,
UserName varchar(50),
ModifiedDate date,
BudgetOld int,
BudgetNew int
)

--creating the trigger 
create trigger t1 on Company.Project
instead of update As
if update(budget)
	insert into auditTable
	values((select Pnumber from inserted),SUSER_NAME(), getdate(),
	(select budget from deleted), (select budget from inserted))

update Company.Project
set budget = 999999
where Pnumber=100
--this has been recorded in auditTable

update Company.Project
set Pnumber=101
where Pnumber=100
--No change in auditTable

--Q5
use ITI

create trigger t2 on department instead of insert As
select 'You can''t insert a new record in that table'

insert into Department(Dept_Id, Dept_Name)
values(80,'test')

--Q6
use Company_SD

create trigger t3 on HR.Employee instead of insert As
if format(GETDATE(),'MMMM')='March'
	select 'Not allowed'
else
	begin
	insert into HR.Employee
	select * from inserted --this is the values to be inserted
	select * from inserted --this is to print the added values
	end


insert into HR.Employee(SSN, Fname)
values(23,'test')

--Q7
use ITI

create table StudentAudit(
ServerUName varchar(50),
AddDate date,
Note varchar(max)
)

create trigger t4 on student after insert As
insert into StudentAudit
values(SUSER_NAME(), GETDATE(),
concat(SUSER_NAME(), ' Insert New Row with Key= ', 
convert(varchar(10),(select st_id from inserted)),' in table Student'))

select * from StudentAudit
insert into Student(St_Id, St_Fname, St_Age)
values(21, 'test2', 34)
select * from StudentAudit

--Q8
create trigger t5 on student instead of delete As
insert into StudentAudit
values(SUSER_NAME(), GETDATE(), 
concat('try to delete Row with Key= ', 
convert(varchar(10),(select st_id from deleted))))

select * from StudentAudit
delete from Student
where st_id = 21
select * from StudentAudit

