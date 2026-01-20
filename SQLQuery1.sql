CREATE DATABASE JOINS

USE JOINS

CREATE TABLE DEPT(DNO INT,DNAME VARCHAR(20),LOCATION VARCHAR(20))

INSERT INTO DEPT VALUES(10,'SALES','HYD')
INSERT INTO DEPT VALUES(20,'ADMIN','CHENNAI')
INSERT INTO DEPT VALUES(30,'DEV','BANG')
INSERT INTO DEPT VALUES(50,'A/C','PUNA')

SELECT * FROM DEPT

CREATE TABLE EMP(ENO INT,ENAME VARCHAR(20),SALARY INT,DNO INT)

INSERT INTO EMP VALUES(101,'WARNER',12000,10)
INSERT INTO EMP VALUES(102,'SMITH',14000,20)
INSERT INTO EMP VALUES(103,'SCOOT',16000,10)
INSERT INTO EMP VALUES(104,'FINCH',18000,40)
INSERT INTO EMP VALUES(105,'STARCH',20000,60)

SELECT * FROM EMP
SELECT * FROM DEPT
select eno,ename,salary,emp.dno,dname,LOCATION from emp inner join dept on emp.dno=dept.dno
select * from emp left outer join dept on emp.dno=dept.dno where dept.dno is null
select * from emp full outer join dept on emp.dno=dept.dno where dept.dno is null or emp.dno is null
select * from emp cross join dept 
                         ---self join
CREATE TABLE EMP1(ENO INT,ENAME VARCHAR(20),MGR_ID INT,SALARY INT,DNO INT)

INSERT INTO EMP1 VALUES(101,'WARNER',102,12000,10)
INSERT INTO EMP1 VALUES(102,'SMITH',101,14000,20)
INSERT INTO EMP1 VALUES(103,'SCOOT',101,16000,10)
INSERT INTO EMP1 VALUES(104,'FINCH',103,18000,40)
INSERT INTO EMP1 VALUES(105,'STARCH',101,20000,60)

SELECT * FROM EMP1

select e.ename as emp,m.ename as mgr from emp1 e inner join emp1 m on e.mgr_id=m.eno
                        ----null values
CREATE TABLE DEPT1(DNO INT,DNAME VARCHAR(20))

INSERT INTO DEPT1 VALUES(10,'SALES')
INSERT INTO DEPT1 VALUES(20,'ADMIN')
INSERT INTO DEPT1 VALUES(30,'DEV')
INSERT INTO DEPT1 VALUES(50,'A/C')
select * from dept1
update dept1 set dname='clark' where dno=20
update dept1 set dno=null where dname='clark'

CREATE TABLE EMP2(ENO INT,ENAME VARCHAR(20),SALARY INT,DNO INT)

INSERT INTO EMP2 VALUES(101,'WARNER',12000,10)
INSERT INTO EMP2 VALUES(102,'SMITH',14000,20)
INSERT INTO EMP2 VALUES(103,'SCOOT',16000,10)
INSERT INTO EMP2 VALUES(104,'FINCH',18000,40)
INSERT INTO EMP2 VALUES(105,'STARCH',20000,60)
select * from emp2
update emp2 set dno=null where eno=104
select * from dept1
select * from emp2
select * from emp2 inner join dept1 on emp2.dno=dept1.dno
select * from emp2 left outer join dept1 on emp2.dno=dept1.dno