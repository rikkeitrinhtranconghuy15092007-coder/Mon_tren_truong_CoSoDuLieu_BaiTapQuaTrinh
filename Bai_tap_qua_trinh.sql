CREATE TABLE departments(
   department_id INT PRIMARY KEY,
   department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(1,'IT'),
(2,'HR'),
(3,'Marketing'),
(4,'Finance');

CREATE TABLE employees(
   employee_id INT PRIMARY KEY,
   full_name VARCHAR(100),
   gender VARCHAR(10),
   salary DECIMAL(10,2),
   hire_date DATE,
   department_id INT,
   FOREIGN KEY(department_id) REFERENCES departments(department_id)
);

INSERT INTO employees VALUES
(1,'Nguyen Van An','Male',15000000,'2024-03-15',1),
(2,'Tran Thi Binh','Female',12000000,'2023-08-10',2),
(3,'Le Van Cuong','Male',18000000,'2025-01-20',1),
(4,'Pham Thi Dung','Female',14000000,'2022-11-01',3),
(5,'Hoang Van Em','Male',10000000,'2024-06-15',1),
(6,'Nguyen Thi Giang','Female',16000000,'2025-03-10',2),
(7,'Do Van Hung','Male',9000000,'2024-01-10',4),
(8,'Le Thi Hoa','Female',22000000,'2023-12-01',3),
(9,'Tran Van Khoa','Male',17000000,'2025-04-20',1),
(10,'Pham Thi Lan','Female',11000000,'2024-08-15',2);

SELECT 
    employee_id AS "Employee ID", 
    full_name AS "Employee Name", 
    salary AS "Monthly Salary"
FROM employees;

SELECT 
    full_name AS "Tên nhân viên", 
    (salary * 12) AS "Annual Salary"
FROM employees;

SELECT 
    full_name AS "Name", 
    hire_date AS "Start Date"
FROM employees;

SELECT COUNT(*) AS "Tổng số nhân viên" 
FROM employees;

SELECT SUM(salary) AS "Tổng quỹ lương" 
FROM employees;

SELECT AVG(salary) AS "Lương trung bình" 
FROM employees;

SELECT MAX(salary) AS "Lương cao nhất" 
FROM employees;

SELECT MIN(salary) AS "Lương thấp nhất" 
FROM employees;

SELECT 
    COUNT(*) AS "Tổng số nhân viên",
    SUM(salary) AS "Tổng lương",
    AVG(salary) AS "Lương trung bình",
    MAX(salary) AS "Lương cao nhất",
    MIN(salary) AS "Lương thấp nhất"
FROM employees;

SELECT 
    department_id, 
    COUNT(*) AS total_employee
FROM employees
GROUP BY department_id;

SELECT 
    department_id, 
    SUM(salary) AS "Tổng lương"
FROM employees
GROUP BY department_id;

SELECT 
    department_id, 
    AVG(salary) AS "Lương trung bình"
FROM employees
GROUP BY department_id;

SELECT 
    department_id, 
    MAX(salary) AS "Lương cao nhất"
FROM employees
GROUP BY department_id;

SELECT 
    department_id, 
    MIN(salary) AS "Lương thấp nhất"
FROM employees
GROUP BY department_id;

SELECT 
    department_id, 
    COUNT(*) AS "Số nhân viên"
FROM employees
GROUP BY department_id
HAVING COUNT(*) >= 3;

SELECT 
    department_id, 
    SUM(salary) AS "Tổng lương"
FROM employees
GROUP BY department_id
HAVING SUM(salary) > 35000000;

SELECT 
    department_id, 
    AVG(salary) AS "Lương trung bình"
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 14000000;

SELECT 
    department_id, 
    COUNT(*) AS "Số nhân viên",
    SUM(salary) AS "Tổng lương"
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2 AND SUM(salary) > 30000000;

SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

SELECT * FROM employees
WHERE salary = (SELECT MIN(salary) FROM employees);

SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

SELECT * FROM employees
WHERE salary < (SELECT AVG(salary) FROM employees);

SELECT * FROM employees
WHERE department_id = (SELECT department_id FROM employees WHERE full_name = 'Nguyen Van An');

SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

SELECT 
    e.full_name AS "Tên nhân viên", 
    d.department_name AS "Tên phòng ban"
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

SELECT 
    e.full_name AS "Tên nhân viên", 
    e.gender AS "Giới tính", 
    d.department_name AS "Tên phòng ban"
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

SELECT 
    e.full_name AS "Tên nhân viên", 
    e.salary AS "Lương", 
    d.department_name AS "Tên phòng ban"
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
ORDER BY e.salary DESC;

SELECT 
    d.department_name, 
    COUNT(e.employee_id) AS total_employee
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name;

SELECT e.* FROM employees e
WHERE e.salary = (
    SELECT MAX(salary) 
    FROM employees 
    WHERE department_id = e.department_id
);

SELECT 
    d.department_name, 
    AVG(e.salary) AS "Lương trung bình phòng"
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > (SELECT AVG(salary) FROM employees);