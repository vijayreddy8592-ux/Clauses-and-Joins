Create Database Employeedb;


USE Employeedb; 

create table departments (
department_id int primary key,
department_name varchar(100)
);





INSERT INTO departments (department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

select * from departments;

--- create location table

create table location (
location_id int primary key auto_increment,
location varchar(30)
);


INSERT INTO location (location) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

select * from location;

-- employee table

create table employees (employee_id int,
 employee_name varchar(50),
 gender enum('M','F'),
 age int,
 hire_date date,
 designation varchar(100),
 department_id int,
 location_id int,
 salary decimal (10,2)
 );
 drop table employees;
 desc employee;
 
 
 --- now insert into employee table
 
 INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

select * from employees;


----Clause & Operators

----DISTINCT VALUES

select distinct salary from employees; 


----ALIAS (AS):

select * from employees; 


select age as employee_age,salary as employee_salary
from employees; 


----WHERE CLAUSE & OPERATORS

----Retrieve employees with a salary greater than ₹50000 and hired before
2016-01-01.


select * from employees where 
salary>50000 and hire_date<'2016-01-01';

select * from employees; 


Find the employee whose designation is missing and fill it with "Data
Scientist".

select designation from employees;


select * from employees 
where designation is null;

--- update 

set sql_safe_updates = 0;

update employees
set designation = 'Data Scientist'
where designation is null;

select designation from employees;



-----Sorting and Grouping Data

----- ORDER BY:
---Find employees sorted by department ID in ascending order and salary in
descending order.


departmentsdepartmentsselect * from employees;

order by department_id asc, salary desc;



---- LIMIT:
-- Display the first 5 employees hired in the year 2018.

select * from employees 
where year(hire_date)=2018
order by hire_date asc
limit 5;


---AGGREGATE FUNCTIONS
----Calculate the sum of all salaries in the Finance department.


select * from employees;

select * from departments;

---department_name is finance,department.id is  7 


select sum(salary) as Finance_salary
from employees where department_id=7;



----Find the minimum age among all employees.


select * from employees;

select min(age) as minimum_age from 
employees;


-----GROUP BY
-----List the maximum salary for each location.


select location_id,max(salary) AS max_salary 
from employees group by  location_id;



---- Calculate the average salary for each designation containing the word 'Analyst'


select designation,avg(salary) as Avarage_salary 
from employees where designation like '%Analyst%' 
group by designation;


----HAVING
---Find departments with less than 3 employees.


select department_id,count(*) AS total_employees from employees group by department_id
HAVING COUNT(*) < 3;





-----Find locations with female employees whose average age is below 30.


select location_id,avg(age) as avarage_age from employees
group by location_id,gender having gender='F' and avg(age)<30;





----INNER JOIN:
----List employee names, their designations, and department names where
employees are assigned to a department.


select e.designation,d.department_name
from employees as e
inner join departments as d
on e.department_id=d.department_id;



-----LEFT JOIN:
-----List all departments along with the total number of employees in each
department, including departments with no employees.


select d.department_name,
count(e.employee_id) as total_employees
from departments d
left join employees e
on d.department_id = e.department_id
group by d.department_name
order by d.department_name;


----RIGHT JOIN:
----Display all locations along with the names of employees assigned to each location.
If no employees are assigned to a location, display NULL for employee name.


select l.location, e.employee_name
FROM employees e
RIGHT JOIN location l
ON e.location_id = l.location_id
ORDER BY l.location;

select * from location;


---CROSS JOIN
---Show all possible combinations of departments and locations.


 select  d.department_name,l.location
 from departments d
cross join location l
order by d.department_name, l.location;

----SELF JOIN:
----Show pairs of employees working in the same department, excluding self-pairs.


SELECT
  e1.employee_name AS employee1,
  e2.employee_name AS employee2,
  e1.department_id
FROM employees e1
JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id
ORDER BY e1.department_id;


---Windows function
---Write a window function query to rank employees by salary using rank().

SELECT
  employee_name,
  salary,
  RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees
ORDER BY salary_rank;


----Write a window function query to rank employees by salary within each department
using DENSE_RANK()


SELECT
  employee_name,
  department_id,
  salary,
  DENSE_RANK() OVER (
    PARTITION BY department_id
    ORDER BY salary DESC
  ) AS dept_salary_rank
FROM employees
ORDER BY department_id, dept_salary_rank;





-----Write a window function query, Running total salary by department

SELECT
  employee_name,
  department_id,
  salary,
  SUM(salary) OVER (
    PARTITION BY department_id
    ORDER BY employee_id
  ) AS running_total
FROM employees
ORDER BY department_id, employee_id;
