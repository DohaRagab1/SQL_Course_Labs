-- Q1
select *
from Employee

--Q2
select Fname, Lname, Salary, Dno
from Employee

--Q3
select Pname, Plocation, Dnum
from Project 

--Q4
select Fname + ' ' + Lname as FullName, salary * 12 * 0.1 as [ANNUAL COMM]
from Employee

--Q5
select SSN, Fname + ' ' + Lname as FullName, Salary
from Employee
where Salary>1000

--Q6
select SSN, Fname + ' ' + Lname as FullName
from Employee
where (Salary * 12)>10000

--Q7
select Fname + ' ' + Lname as FullName, Salary
from Employee
where Sex='F'

--Q8
select Dnum, Dname
from Departments
where MGRSSN=968574

--Q9
select Pnumber, Pname, Plocation
from Project
where Dnum=10
