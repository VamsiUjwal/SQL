create database ramesh
use ramesh
create table student(Sid int,SName varchar(20),     Class varchar(20),fees int)
sp_help student
insert into student values(101,'Ramesh','10',60000),(102,'Sony','B.Tech',100000)
`
drop table student