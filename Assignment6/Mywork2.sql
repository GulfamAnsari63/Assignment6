CREATE TABLE Employee (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    exp INT CHECK (exp >= 2),
    salary INT CHECK (salary BETWEEN 12000 AND 30000),
    department_name VARCHAR(20)
    CHECK (department_name IN ('HR','Sales','Accts','IT')),
    manager_name VARCHAR(50)
);

INSERT INTO Employee
(name, exp, salary, department_name, manager_name)
VALUES

('Aman',3,15000,'HR','Deepak'),

('Ajay',5,22000,'Sales','Vijay'),

('Ramesh',7,28000,'Accts','Deepak'),

('Anita',4,17000,'IT','Karan'),

('Akash',6,25000,'HR','Deepak');

SELECT * FROM employee;



--  1. Dsiplay employee id , name , salary.
SELECT employee_id, name, salary FROM Employee;

--  2.Display employee id , where Employee ID  , name where Name of Employee ,   salary Salary of Employee shud be displayed
SELECT employee_id AS 'Employee ID', name AS 'Name of Employee', salary AS 'Salary of Employee' FROM Employee;


-- 3.Display  name  salary and also incremented salary for all the employees
SELECT name, salary, salary + (salary*0.10) AS incremented_salary FROM Employee;

-- 4. Display Total salary dispursed for all the departments
SELECT department_name, SUM(salary) AS total_salary FROM Employee GROUP BY department_name;

-- 5. Display total salary, maximum salary, Average salary given in all the deprtments
SELECT department_name, SUM(salary) AS total_salary, MAX(salary) AS max_salary, AVG(salary) AS avg_salary FROM Employee GROUP BY department_name;

-- 6. Depending uopn salary, arrange the records 
SELECT * FROM Employee ORDER BY salary ASC;
SELECT * FROM Employee ORDER BY salary DESC;

-- 7. Give a unique sequence to all the employees
SELECT ROW_NUMBER() OVER() AS sequence_no, name, salary FROM Employee;

-- 8. Depending uopn salary, giv ranking tp all the employees
SELECT name, salary, RANK() OVER(ORDER BY salary DESC) AS ranking FROM Employee;

-- 9. Add one more column age in employees table
ALTER TABLE Employee ADD age INT;

-- 10. By default its value shud be 26
ALTER TABLE Employee MODIFY age INT DEFAULT 26 CHECK(age BETWEEN 26 AND 60);

-- 11. Its range is 26 - 60
--  What value will be there for the records for this column now.
--  How can u put value 26 for all the records
UPDATE Employee SET age = 26;

 
-- 12. how many departments are there in the department
SELECT COUNT(DISTINCT department_name) FROM Employee;

-- 13. Display all the names of the employees in upper case
SELECT UPPER(name) FROM Employee;

-- 14. DIpslay only the first four alphbets from all the names
SELECT SUBSTRING(name,1,4) FROM Employee;

-- 15. DIsplay the position of a in all the names
SELECT name, INSTR(name,'a') FROM Employee; 

-- 16.Display total number of employees working in every department
SELECT department_name, COUNT(*) AS total_employees FROM Employee GROUP BY department_name;

-- 17.Display total number of employees working for every Manager
SELECT manager_name, COUNT(*) AS total_employees FROM Employee GROUP BY manager_name;

-- 18. DIsplay all the recirds where employee ID is 101, 102 or 110
SELECT * FROM Employee WHERE employee_id IN (101,102,110);


-- 19. GIve all records where empl id is in between 101 and 110
SELECT * FROM Employee WHERE employee_id BETWEEN 101 AND 110;

-- 20. Give all records where department is HR
SELECT * FROM Employee WHERE department_name='HR';

-- 21. Give all records where department is HR or Accts
SELECT * FROM Employee WHERE department_name IN ('HR','Accts'); 

-- 22. Give all records where name starts with A
SELECT * FROM Employee WHERE name LIKE 'A%';

-- 23. GIve all records where name contains a
SELECT * FROM Employee WHERE name LIKE '%a%'; 

-- 24. Give all records where average sales is less than 12000 department wise
SELECT department_name,AVG(salary) AS avg_salary FROM Employee GROUP BY department_name HAVING AVG(salary) < 12000;

-- 25. Give records where department is not Accts and sales is not in between 10000 and 20000
SELECT * FROM Employee WHERE department_name != 'Accts' AND salary NOT BETWEEN 10000 AND 20000;