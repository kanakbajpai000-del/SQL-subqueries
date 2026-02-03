create database subqueries;
use subqueries;
create table employee(
emp_id int,
name varchar (50),
department_id varchar(50),
salary int);
insert into employee(emp_id, name, department_id, salary)
values
(101, 'Abhishek', 'D01', 62000),
(102, 'Shubham', 'D01', 58000),
(103, 'Priya', 'D02', 67000),
(104, 'Rohit', 'D02', 64000),
(105, 'Neha', 'D03', 72000),
(106, 'Aman', 'D03', 55000),
(107, 'Ravi', 'D04', 60000),
(108, 'Sneha', 'D04', 75000),
(109, 'Kiran', 'D05', 70000),
(110, 'Tanuja', 'D05', 65000);

select * from employee;

create table department(
department_id varchar (50),
department_name varchar (50),
location varchar(50));

insert into department (department_id, department_name, location)
values
('D01', 'sales', 'Mumbai'),
('D02', 'Marketing', 'Delhi'),
('D03', 'Finance', 'Pune'),
('D04', 'HR', 'Bengaluru'),
('D05', 'IT', 'Hyderabad');
select* from department;

create table sale(
sale_id int,
emp_id int,
sale_amount int,
sale_date date);

insert into sale(sale_id, emp_id, sale_amount, sale_date)
values
(201, 101, 4500, '2025-01-05'),
(202 ,102,7800,'2025-01-10'),
(203, 103,6700, '2025-01-14'),
(204,104, 12000, '2025-01-20'),
(205, 105, 9800,'2025-02-02'),
(206, 106, 10500, '2025-02-05'),
(207,107, 3200,'2025-02-09'),
(208,108, 5100, '2025-02-15'),
(209, 109, 3900, '2025-02-20'),
(210, 110, 7200, '2025-03-01');

select* from sale;
/*Retrieve the names of employees who earn more than the average salary of all employees.*/

select name, salary from employee

where salary > (select avg(salary) from employee);

/*Find the employees who belong to the department with the highest average salary.*/
SELECT e.name, d.department_name, e.salary
FROM employee e
JOIN department d 
ON e.department_id = d.department_id
WHERE e.department_id = (
    SELECT department_id
    FROM employee
    GROUP BY department_id
    ORDER BY AVG(salary) DESC
    LIMIT 1);
    
    /*List all employees who have made at least one sale.*/

 
 SELECT emp_id, name
FROM employee
WHERE emp_id IN (
    SELECT emp_id
    FROM sale);

/*Find the employee with the highest sale amount.*/

select e.name, max( sale_amount)
from employee as e join sale as s on e. emp_id = s. emp_id
group by e. name
order by max( sale_amount) desc
limit 1;

/*Retrieve the names of employees whose salaries are higher than Shubham’s salary.*/
SELECT name
FROM employee
WHERE salary > (
    SELECT salary
    FROM employee
    WHERE name = 'Shubham');

/*Find employees who work in the same department as Abhishek*/


SELECT name
FROM employee
WHERE department_id = (
    SELECT department_id
    FROM employee
    WHERE name = 'Abhishek');
    
    /*List departments that have at least one employee earning more than ₹60,000.*/
    
    select  distinct department_name
    from employee as a join department as b on a . department_id = b. department_id
    where salary >=60000;
        
        /*Find the department name of the employee who made the highest sale.*/
SELECT e.name, d.department_name
FROM employee e
JOIN sale s 
ON e.emp_id = s.emp_id
JOIN department d
ON e.department_id = d.department_id
WHERE s.sale_amount =(
    SELECT MAX(sale_amount)
    FROM sale);

/*Retrieve employees who have made sales greater than the average sale amount.*/

select name 
from employee as a join sale as b on a. emp_id = b. emp_id
where  b.sale_amount>(select avg(sale_amount) from sale);

/*Find the total sales made by employees who earn more than the average salary*/

select sum(sale_amount)
from employee as e join sale as s on e.emp_id = s.emp_id
where e. salary > ( select avg(salary) from employee);

/*Find employees who have not made any sales*/

SELECT emp_id, name
FROM employee
WHERE emp_id NOT IN (
    SELECT emp_id
    FROM sale);

/*List departments where the average salary is above ₹55,000.*/

select a. department_name
from department as a join employee as b on a.department_id = b. department_id
group by department_name
having avg(salary) > 55000;

/*Retrieve department names where the total sales exceed ₹10,000.*/


select a. department_name
from department as a join employee as b on a.department_id = b. department_id
join sale as s on  b. emp_id = s. emp_id
where sale_amount >10000;

/*Find the employee who has made the second-highest sale*/

select name 
from employee as e join sale as s on e.emp_id = s.emp_id
where sale_amount <(
select max(sale_amount)
from  sale )
order by salary asc
limit 1 ;


    /*Retrieve the names of employees whose salary is greater than the highest sale amount recorded.*/
    
    select e. name 
    from employee as e join sale as s on e . emp_id = s. emp_id 
    where salary > ( select max(sale_amount) from sale );


