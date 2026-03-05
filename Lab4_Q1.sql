--Use TestDB

create table Instructor(
id int primary key identity (1,1),
Fname varchar(20),
Lname varchar(20),
BD date,
overtime int,
salary int default 3000,
hiredate date default getdate(),
address varchar(20),
Age as (year(getdate())- year(BD)) persisted,
NetSalary as salary + overtime persisted,



constraint c1 check (salary between 1000 and 5000),
constraint c2 unique (overtime),
constraint c3 check (address in ('Cairo', 'Alex')),

)

create table Course (
cid int primary key identity (1,1),
Cname varchar(20),
duration int,

constraint c4 unique(duration)
)

create table Lab (
lid int identity (1,1),
location varchar(20),
capacity int,
cid int,

constraint c5 primary key (lid, cid),
constraint c6 foreign key (cid) references Course(cid)
on delete cascade 
on update cascade ,
constraint c7 check (capacity<20)

)

create table teaching(
iid int,
cid int,

constraint c8 primary key (iid, cid),
constraint c9 foreign key (cid) references Course(cid)
on delete cascade 
on update cascade ,
constraint c10 foreign key (iid) references Instructor(id)
on delete cascade 
on update cascade
)