-- ==========================================
-- KHỞI TẠO CƠ SỞ DỮ LIỆU
-- ==========================================

-- Tạo bảng departments
CREATE TABLE departments(
   department_id INT PRIMARY KEY,
   department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(1,'IT'),
(2,'HR'),
(3,'Marketing'),
(4,'Finance');

-- Tạo bảng employees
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


-- ==========================================
-- TRUY VẤN DỮ LIỆU (30 CÂU BÀI TẬP)
-- ==========================================

-- Câu 1: Hiển thị ID, Tên và Lương tháng với Alias yêu cầu
SELECT 
    employee_id AS [Employee ID], 
    full_name AS [Employee Name], 
    salary AS [Monthly Salary]
FROM employees;

-- Câu 2: Tính lương năm (Annual Salary)
SELECT 
    full_name AS [Tên nhân viên], 
    (salary * 12) AS [Annual Salary]
FROM employees;

-- Câu 3: Hiển thị Tên và Ngày vào làm với Alias tiếng Anh
SELECT 
    full_name AS [Name], 
    hire_date AS [Start Date]
FROM employees;

-- Câu 4: Đếm tổng số nhân viên trong công ty
SELECT COUNT(*) AS [Tổng số nhân viên] 
FROM employees;

-- Câu 5: Tính tổng quỹ lương của công ty
SELECT SUM(salary) AS [Tổng quỹ lương] 
FROM employees;

-- Câu 6: Tính lương trung bình của công ty
SELECT AVG(salary) AS [Lương trung bình] 
FROM employees;

-- Câu 7: Tìm mức lương cao nhất
SELECT MAX(salary) AS [Lương cao nhất] 
FROM employees;

-- Câu 8: Tìm mức lương thấp nhất
SELECT MIN(salary) AS [Lương thấp nhất] 
FROM employees;

-- Câu 9: Hiển thị đồng thời các chỉ số tổng hợp toàn công ty
SELECT 
    COUNT(*) AS [Tổng số nhân viên],
    SUM(salary) AS [Tổng lương],
    AVG(salary) AS [Lương trung bình],
    MAX(salary) AS [Lương cao nhất],
    MIN(salary) AS [Lương thấp nhất]
FROM employees;

-- Câu 10: Đếm số lượng nhân viên của từng phòng ban (theo mã phòng)
SELECT 
    department_id, 
    COUNT(*) AS total_employee
FROM employees
GROUP BY department_id;

-- Câu 11: Tính tổng lương của từng phòng ban
SELECT 
    department_id, 
    SUM(salary) AS [Tổng lương]
FROM employees
GROUP BY department_id;

-- Câu 12: Tính lương trung bình của từng phòng ban
SELECT 
    department_id, 
    AVG(salary) AS [Lương trung bình]
FROM employees
GROUP BY department_id;

-- Câu 13: Tìm mức lương cao nhất của từng phòng ban
SELECT 
    department_id, 
    MAX(salary) AS [Lương cao nhất]
FROM employees
GROUP BY department_id;

-- Câu 14: Tìm mức lương thấp nhất của từng phòng ban
SELECT 
    department_id, 
    MIN(salary) AS [Lương thấp nhất]
FROM employees
GROUP BY department_id;

-- Câu 15: Hiển thị các phòng ban có từ 3 nhân viên trở lên
SELECT 
    department_id, 
    COUNT(*) AS [Số nhân viên]
FROM employees
GROUP BY department_id
HAVING COUNT(*) >= 3;

-- Câu 16: Hiển thị các phòng ban có tổng lương lớn hơn 35 triệu
SELECT 
    department_id, 
    SUM(salary) AS [Tổng lương]
FROM employees
GROUP BY department_id
HAVING SUM(salary) > 35000000;

-- Câu 17: Hiển thị các phòng ban có lương trung bình lớn hơn 14 triệu
SELECT 
    department_id, 
    AVG(salary) AS [Lương trung bình]
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 14000000;

-- Câu 18: Phòng ban có nhân viên nhiều hơn 2 người và tổng lương trên 30 triệu
SELECT 
    department_id, 
    COUNT(*) AS [Số nhân viên],
    SUM(salary) AS [Tổng lương]
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2 AND SUM(salary) > 30000000;

-- Câu 19: Tìm nhân viên có lương cao nhất
SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- Câu 20: Tìm nhân viên có lương thấp nhất
SELECT * FROM employees
WHERE salary = (SELECT MIN(salary) FROM employees);

-- Câu 21: Tìm nhân viên có lương lớn hơn lương trung bình của công ty
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Câu 22: Tìm nhân viên có lương nhỏ hơn lương trung bình của công ty
SELECT * FROM employees
WHERE salary < (SELECT AVG(salary) FROM employees);

-- Câu 23: Tìm nhân viên cùng phòng ban với "Nguyen Van An"
SELECT * FROM employees
WHERE department_id = (SELECT department_id FROM employees WHERE full_name = 'Nguyen Van An');

-- Câu 24: Tìm nhân viên có lương bằng mức lương cao nhất trong công ty
SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- Câu 25: Hiển thị Tên nhân viên và Tên phòng ban
SELECT 
    e.full_name AS [Tên nhân viên], 
    d.department_name AS [Tên phòng ban]
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- Câu 26: Hiển thị Tên nhân viên, Giới tính và Tên phòng ban
SELECT 
    e.full_name AS [Tên nhân viên], 
    e.gender AS [Giới tính], 
    d.department_name AS [Tên phòng ban]
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- Câu 27: Hiển thị Tên nhân viên, Lương, Tên phòng ban (Sắp xếp lương giảm dần)
SELECT 
    e.full_name AS [Tên nhân viên], 
    e.salary AS [Lương], 
    d.department_name AS [Tên phòng ban]
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
ORDER BY e.salary DESC;

-- Câu 28: Đếm số nhân viên theo tên phòng ban (Giữ lại phòng ban chưa có nhân viên)
SELECT 
    d.department_name, 
    COUNT(e.employee_id) AS total_employee
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name;

-- Câu 29: Hiển thị thông tin nhân viên có lương cao nhất trong từng phòng ban
SELECT e.* FROM employees e
WHERE e.salary = (
    SELECT MAX(salary) 
    FROM employees 
    WHERE department_id = e.department_id
);

-- Câu 30: Các phòng ban có lương trung bình cao hơn lương trung bình toàn công ty
SELECT 
    d.department_name, 
    AVG(e.salary) AS [Lương trung bình phòng]
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > (SELECT AVG(salary) FROM employees);