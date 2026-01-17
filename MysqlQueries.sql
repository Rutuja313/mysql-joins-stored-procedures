select * from employee;
select * from department;
select * from designation;
UPDATE `employeedb`.`employee` SET `designation_id` = NULL WHERE (`id` = '2');

CREATE DATABASE join_practice;
USE join_practice;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Finance'),
(40, 'Marketing');

INSERT INTO employees VALUES
(1, 'Rutuja', 60000, 10, NULL),
(2, 'Priya', 55000, 20, 1),
(3, 'Vaishnavi', 65000, 10, 1),
(4, 'Anjali', 50000, NULL, 2),
(5, 'Neha', 52000, 30, 1);

INSERT INTO projects VALUES
(101, 'Website Revamp', 10),
(102, 'Payroll System', 20),
(103, 'Budget Analysis', 30),
(104, 'Market Survey', 40);

select * from employees;
select * from departments;
select * from projects;

#Inner Join
SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

#Left Join
SELECT e.emp_name, d.dept_name, p.project_name
FROM projects p
right JOIN departments d
ON p.dept_id = d.dept_id
right join employees e
on e.dept_id = d.dept_id;

#Right Join
SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;

#Full Join
SELECT e.emp_name, d.dept_name
FROM employees e
right JOIN departments d
ON e.dept_id = d.dept_id

UNION

SELECT e.emp_name, d.dept_name
FROM employees e
left JOIN departments d
ON e.dept_id = d.dept_id;

#Cross Join
SELECT e.emp_name, p.project_name
FROM employees e
CROSS JOIN projects p;

#Self Join
SELECT e.emp_name AS Employee,
       m.emp_name AS Manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.emp_id;

#JOIN with 3 Tables
SELECT e.emp_name, d.dept_name, p.project_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id
INNER JOIN projects p ON d.dept_id = p.dept_id;

#LEFT JOIN with Condition
SELECT e.emp_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;

#RIGHT JOIN with Condition
SELECT d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;


#Stored Procedures:
#1.check_salary
CREATE DEFINER=`root`@`localhost` PROCEDURE `check_salary`(IN sal DECIMAL(10,2))
BEGIN
    IF sal >= 60000 THEN
        SELECT 'High Salary' AS Status;
    ELSE
        SELECT 'Average Salary' AS Status;
    END IF;
END

CALL check_salary(55000);


#2. count_employees_by_dept
CREATE DEFINER=`root`@`localhost` PROCEDURE `count_employees_by_dept`(
    IN deptId INT,
    OUT empCount INT
)
BEGIN
    SELECT COUNT(*) INTO empCount
    FROM employees
    WHERE dept_id = deptId;
END

CALL count_employees_by_dept(10, @total);
SELECT @total;


#3. get_all_employees
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_all_employees`()
BEGIN
    SELECT * FROM employees;
END

CALL get_all_employees();

#4. get_employees_by_dept
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_employees_by_dept`(IN deptId INT)
BEGIN
    SELECT emp_id, emp_name, salary
    FROM employees
    WHERE dept_id = deptId;
END

CALL get_employees_by_dept(10);

#5. get_salary_grade
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_salary_grade`(IN sal DECIMAL(10,2))
BEGIN
    CASE
        WHEN sal >= 65000 THEN SELECT 'A Grade';
        WHEN sal >= 55000 THEN SELECT 'B Grade';
        ELSE SELECT 'C Grade';
    END CASE;
END

CALL get_salary_grade(56000)

#6. print_numbers
CREATE DEFINER=`root`@`localhost` PROCEDURE `print_numbers`()
BEGIN
    DECLARE i INT DEFAULT 1;

    simple_loop: LOOP
        SELECT i;
        SET i = i + 1;

        IF i > 5 THEN
            LEAVE simple_loop;
        END IF;
    END LOOP;
END

CALL print_numbers();

#7. while_example
CREATE DEFINER=`root`@`localhost` PROCEDURE `while_example`()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 5 DO
        SELECT i;
        SET i = i + 1;
    END WHILE;
END

CALL while_example();


# Functions:

#1. annual salary
CREATE DEFINER=`root`@`localhost` FUNCTION `annual_salary`(monthly_salary DECIMAL(10,2)) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    RETURN monthly_salary * 12;
END


SELECT emp_name, annual_salary(salary) AS yearly_salary
FROM employees;

#2. salary_level
CREATE DEFINER=`root`@`localhost` FUNCTION `salary_level`(sal DECIMAL(10,2)) RETURNS varchar(20) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
    IF sal >= 60000 THEN
        RETURN 'High';
    ELSE
        RETURN 'Low';
    END IF;
END

SELECT salary_level(60000);

SELECT emp_name, salary
FROM employees
WHERE salary_level(salary) = 'High';
