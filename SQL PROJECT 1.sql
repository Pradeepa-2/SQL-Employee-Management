create database tcs;
use tcs;
CREATE TABLE employee
(
empid INT PRIMARY KEY,
name VARCHAR(50),
department VARCHAR(50),
salary VARCHAR(50),
city VARCHAR(50) ,
bonus VARCHAR(50));

INSERT INTO employee
VALUES
(101,'Arun','IT',50000,'Chennai',5000),

(102,'Priya','HR',45000,'Bangalore',NULL),

(103,'Rahul','IT',60000,'Bangalore',7000),

(104,'Divya','Sales',40000,'Chennai',4000),

(105,'Kiran','IT',55000,'Hyderabad',NULL);

select *from employee where department='IT';
select * from employee where salary>50000;
select * from employee where salary<50000;
select * from employee where city='chennai';
select * from employee where salary=45000;

select * from employee where department ='IT'and salary >50000;
select * from employee where city = 'Bangalore' and salary> 50000;
select * from employee where department='IT' and city ='Bangalore';

select * from employee where department = 'IT' or department='HR';
select * from employee where city= 'chennai' or city ='Bangalore';
select * from employee where salary= 40000 or salary=60000;

select * from employee where not department ='IT';
select * from employee where not city='chennai';
select * from employee where not salary = 50000;

select Distinct * from employee where salary between 40000 and 50000;
select Distinct * from employee where salary between 45000 and 60000;
select Distinct * from employee where empid between 102 and 104;

select Distinct* from employee where city in  ('chennai','Bangalore','Hyderabad');
select Distinct* from employee where department in('IT','Sales');
select Distinct* from employee where salary in(40000,50000, 60000);

select Distinct * from employee where name like 'A%' ;
select Distinct * from employee where name like 'P%' ;
select Distinct * from employee where name like '%n' ;
select Distinct * from employee where name like '%i%';
select Distinct * from employee where city like '%a%';

select Distinct * from employee where name like 'A%';
select Distinct * from employee where name like '%a';
select Distinct * from employee where name like '%ra%';
select Distinct * from employee where name like '____';
select Distinct * from employee where name like 'A___%';

select Distinct * from employee where Bonus is NULL;
select Distinct name from employee where Bonus is NULL;

select Distinct * from employee where Bonus is not NULL;
select Distinct name, Bonus from employee where Bonus is not NULL;

select Distinct * from employee order by Salary;

select Distinct * from employee order by Salary asc;
select Distinct * from employee order by Salary desc;

select Distinct * from employee order by name asc;
select Distinct * from employee order by name desc;
select Distinct * from employee order by department asc,Salary desc;

select Distinct count(*) from employee;
select Distinct count(bonus) from employee;
select Distinct count(department='IT') from employee;
select distinct sum(salary) from employee;
select distinct sum(bonus) from employee;
select distinct avg(salary) from employee;
select distinct avg(salary) from employee where department='IT';
select distinct min(salary) from employee;
select distinct min(bonus) from employee;
select distinct max(salary) from employee;
select distinct max(salary) from employee;
 -- group by--
SELECT distinct department, COUNT(*) AS number_of_employees
FROM employee GROUP BY department;
select distinct department,sum(salary) from employee group by department;
select distinct department,avg(salary) from employee group by department;
select distinct department,max(salary) from employee group by department;
select distinct city,count(*) from employee group by city;
select distinct city,sum(salary) from employee group by city;

-- Having --
SELECT department, COUNT(*) AS number_of_employees FROM employee GROUP BY department
HAVING COUNT(*) > 1;
SELECT department, sum(salary) AS Gsalary FROM employee GROUP BY department
HAVING sum(salary) > 100000;
SELECT department,avg(salary) AS Gsalary FROM employee GROUP BY department
HAVING avg(salary) > 50000;
SELECT department, max(salary) AS Gsalary FROM employee GROUP BY department
HAVING max(salary) > 55000;
SELECT distinct city, count(*) AS emp FROM employee GROUP BY city
HAVING count(*)>1 ;

select distinct * from employee where department='IT'and salary > 50000 order by salary desc;
select distinct department,avg(salary) as ASalary from employee group by department 
having avg(salary)> 45000;
select distinct department, sum(salary) from employee group by department order by sum(salary) desc;
select distinct city ,count(*) from employee group by city having count(*)>1;
select distinct * from employee where salary between 45000 and 60000 order by salary desc ; 
select distinct * from employee where city in('Chennai' or 'Bangalore') and  salary> 40000; 
select distinct department,max(salary) from employee group by department order by max(salary) desc;










