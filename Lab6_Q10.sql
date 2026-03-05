--Logging with the new user ITIStud to test the permissions

select * from department
select * from Student
select * from Course

insert into Student(st_id, st_fname)
values(20, 'test')

delete from Student where St_Id=20

update Student 
set St_Fname='testt'
where St_Id=20