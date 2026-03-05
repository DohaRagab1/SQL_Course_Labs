--Q1
(select D.Dependent_name, D.Sex
from Dependent D join Employee E
on E.SSN = D.ESSN and D.sex='F' and E.sex='F')
Union
(select D.Dependent_name, D.Sex
from Dependent D join Employee E
on E.SSN = D.ESSN and D.sex='M' and E.sex='M')

--Q2
select p.pname, sum(w.hours)
from project p, Works_for w
where p.Pnumber=w.Pno
group by w.pno, p.pname

--Q3
select *
from Departments
where Dnum = (
select Dno from Employee where SSN = (
select min(SSN)
from Employee))

--Q4
select d.Dname, min(e.salary), max(e.salary), avg(e.salary)
from Employee e join Departments d
on e.Dno=d.Dnum
group by d.Dnum, d.Dname

--Q5
select m.Fname+' '+m.Lname as MgrName
from Employee e join Employee m 
on e.Superssn=m.SSN and m.SSN not in
(select ESSN from Dependent)

--Q6
/* select avg(salary)
from Employee
select avg(salary)
from Employee
group by Dno */

select d.Dnum, d.Dname, count(e.SSN)
from Employee e join Departments d
on e.Dno=d.Dnum
group by d.Dnum, d.Dname
having avg(e.salary)< (
select avg(salary)
from Employee)

--Q7
select e.Fname+' '+e.Lname as EName, p.Pname
from Employee e, Project p, Works_for w
where w.ESSn=e.SSN and w.Pno=p.Pnumber
order by p.Dnum, e.Lname, e.Fname

--Q8
select distinct salary
from Employee
where salary in (
select distinct top 2 salary
from Employee
order by salary desc)

--Q9
select e.Fname+' '+e.Lname
from Employee e join Dependent d
on e.SSN=d.ESSN and e.Fname+' '+e.Lname=d.Dependent_name

--Q10
select SSN, Fname
from Employee
where exists (
select ESSN from Dependent)

--Q11
select * from Departments
insert into Departments(Dname, Dnum, MGRSSN, [MGRStart Date])
values('DEPT IT', 100, 112233, '1-11-2006')
select * from Departments

--Q12
--a
update Departments
set MGRSSN=968574
where Dnum=100

update Departments
set MGRSSN=102672
where Dnum=20
select * from Departments

--b
update Employee
set Dno=20
where SSN = 102673
select * from Employee

--c
update Employee
set Superssn=102672
where SSN = 102660
select * from Employee

--Q13
--try to directly delete
/*delete from Employee
where SSN= 223344*/
--Error

--Delete dependents
select * from Dependent
delete from Dependent
where ESSN= 223344
select * from Dependent

--Update MGRSSN
update Departments
set MGRSSN= 321654
where MGRSSN=223344
select * from Departments

--Delete WorksFor
select * from Works_for
delete from Works_for
where ESSN= 223344
select * from Works_for

-- change SuperSSN to 321654
update Employee
set Superssn=321654
where Superssn = 223344
select * from Employee

-- finally delete this employee
delete from Employee
where SSN= 223344

select * from Employee

--Q14
select * from Employee
update Employee
set Salary *=1.3
where SSN in 
(select e.SSN
from Project p, Works_for w, Employee e
where p.Pnumber=w.Pno and w.ESSn=e.SSN
and p.Pname='Al Rawdah')
select * from Employee


select * from Employee
select * from Departments
select * from Dependent
select * from Project
select * from Works_for