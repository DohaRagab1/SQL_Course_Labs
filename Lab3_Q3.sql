--Q1
select D.Dnum, D.Dname, E.SSN, E.Fname+' '+E.Lname as Name
from Departments D join Employee E
on D.MGRSSN = E.SSN

--Q2
select D.Dname, P.Pname
from Departments D join Project P
on D.Dnum = P.Dnum

--Q3
select *
from Dependent D join Employee E
on D.ESSN = E.SSN

--Q4
select Pnumber, Pname, Plocation
from Project
where City in ('Alex', 'Cairo')

--Q5
select *
from Project
where Pname LIKE 'a%'

--Q6
select * 
from Employee
where Dno = 30 and Salary between 1000 and 2000

--Q7
select E.Fname+' '+E.Lname as Name
from Employee E, Project P, Works_for W
where W.Pno=P.Pnumber and W.ESSn=E.SSN
and P.Dnum=10 and W.Hours >=10 and P.Pname='Al Rawdah'

--Q8
select *
from Employee E join Employee S
on E.Superssn=S.SSN and S.Fname='Kamel' and S.Lname='Mohamed'

--Q9
select E.Fname+' '+E.Lname as Name, P.Pname
from Employee E, Project P, Works_for W
where E.SSN=W.ESSn and W.Pno=P.Pnumber
order by P.Pname

--Q10
select P.Pnumber, D.Dname, E.Lname, E.Address, E.Bdate
from Project P, Departments D,Employee E
where P.Dnum = D.Dnum and D.MGRSSN=E.SSN
and P.City='Cairo'

--Q11
select *
from Employee E join Employee S
on E.Superssn=S.SSN

--Q12
select *
from Employee E left outer join Dependent D
on D.ESSN = E.SSN

--Q13
insert into Employee(Fname, Lname, Dno, SSN, Superssn, Salary)
values ('Doha', 'Ragab', 30, 102672, 112233, 3000)
select * from Employee

--Q14
insert into Employee(Fname, Lname, Dno, SSN)
values ('Ali', 'Ali', 30, 102660)
select * from Employee

--Q15
Update Employee
set Salary*=1.2
where SSN = 102672
select * from Employee



select* from Departments
select* from Project
select * from Employee
select * from  Works_for
select * from Dependent