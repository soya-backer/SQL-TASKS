-- SQL PRACTICE DATABASES
-- 1. company_db : departments, employees, monthly_sales
-- 2. college_db : students, courses, enrollments, semester_results
-- Safe to re-run any time: each database is dropped and rebuilt.
--
-- Relations (foreign keys):
--   employees.department_id       -> departments.department_id
--   employees.manager_id          -> employees.employee_id
--   monthly_sales.employee_id     -> employees.employee_id
--   enrollments.student_id        -> students.student_id
--   enrollments.course_id         -> courses.course_id
--   semester_results.student_id   -> students.student_id
-- =====================================================

DROP DATABASE IF EXISTS company_db;
CREATE DATABASE company_db;
USE company_db;

CREATE TABLE departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(30) NOT NULL,
    location        VARCHAR(30)
);

INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'HR', 'Kochi'),
(20, 'Finance', 'Mumbai'),
(30, 'IT', 'Bengaluru'),
(40, 'Sales', 'Chennai'),
(50, 'Marketing', 'Delhi'),
(60, 'Legal', 'Kochi');

CREATE TABLE employees (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(30) NOT NULL,
    last_name     VARCHAR(30) NOT NULL,
    email         VARCHAR(60) UNIQUE,
    job_title     VARCHAR(40),
    department_id INT,
    salary        DECIMAL(10,2),
    commission    DECIMAL(8,2),
    hire_date     DATE,
    city          VARCHAR(30),
    manager_id    INT,
    mobile        VARCHAR(15),
    home_phone    VARCHAR(15),
    office_phone  VARCHAR(15),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

INSERT INTO employees
(employee_id, first_name, last_name, email, job_title, department_id, salary, commission, hire_date, city, manager_id, mobile, home_phone, office_phone) VALUES
(1, 'Arun', 'Menon', 'arun.menon@company.com', 'Managing Director', NULL, 250000.00, NULL, '2018-01-15', 'Kochi', NULL, '9946101111', NULL, NULL),
(2, 'Priya', 'Nair', 'priya.nair@company.com', 'HR Manager', 10, 90000.00, NULL, '2018-06-01', 'Kochi', 1, NULL, '0484-2015838', '0484-4002468'),
(3, 'Suresh', 'Kumar', 'suresh.kumar@company.com', 'Finance Manager', 20, 110000.00, NULL, '2018-03-12', 'Mumbai', 1, NULL, NULL, '022-4003702'),
(4, 'Anita', 'Sharma', 'anita.sharma@company.com', 'IT Manager', 30, 140000.00, NULL, '2018-02-20', 'Bengaluru', 1, '9847104444', '080-2031676', NULL),
(5, 'Rajesh', 'Iyer', 'rajesh.iyer@company.com', 'Sales Manager', 40, 120000.00, 10000.00, '2019-01-10', 'Chennai', 1, NULL, NULL, NULL),
(6, 'Meera', 'Pillai', 'meera.pillai@company.com', 'Marketing Manager', 50, 115000.00, NULL, '2019-04-05', 'Delhi', 1, NULL, '011-2047514', NULL),
(7, 'Divya', 'Thomas', 'divya.thomas@company.com', 'HR Executive', 10, 45000.00, NULL, '2020-07-13', 'Kochi', 2, '9633107777', NULL, '0484-4008638'),
(8, 'Kiran', 'Das', 'kiran.das@company.com', 'HR Executive', 10, 47000.00, NULL, '2021-02-01', 'Chennai', 2, NULL, '044-2063352', '044-4009872'),
(9, 'Sneha', 'George', 'sneha.george@company.com', 'Recruiter', 10, 42000.00, NULL, '2022-09-19', 'Kochi', 2, '9946109999', NULL, NULL),
(10, 'Vikram', 'Rao', 'vikram.rao@company.com', 'Accountant', 20, 60000.00, NULL, '2019-08-26', 'Mumbai', 3, NULL, '022-2079190', '022-4012340'),
(11, 'Lakshmi', 'Menon', 'lakshmi.menon@company.com', 'Accountant', 20, 62000.00, NULL, '2020-01-06', 'Mumbai', 3, NULL, NULL, '022-4013574'),
(12, 'Farhan', 'Ali', 'farhan.ali@company.com', 'Financial Analyst', 20, 70000.00, NULL, '2021-06-14', 'Delhi', 3, '9847113332', '011-2095028', NULL),
(13, 'Neha', 'Joshi', 'neha.joshi@company.com', 'Accountant', 20, 58000.00, NULL, '2023-03-27', 'Mumbai', 3, NULL, NULL, NULL),
(14, 'Rohit', 'Verma', 'rohit.verma@company.com', 'Software Developer', 30, 85000.00, NULL, '2020-10-12', 'Bengaluru', 4, NULL, '080-2110866', NULL),
(15, 'Aisha', 'Khan', 'aisha.khan@company.com', 'Software Developer', 30, 90000.00, NULL, '2019-11-04', 'Bengaluru', 4, '9633116665', NULL, '080-4018510'),
(16, 'Sanjay', 'Pillai', 'sanjay.pillai@company.com', 'Data Analyst', 30, 75000.00, NULL, '2021-08-09', 'Kochi', 4, NULL, '0484-2126704', '0484-4019744'),
(17, 'Deepa', 'Nair', 'deepa.nair@company.com', 'Data Analyst', 30, 72000.00, NULL, '2022-05-16', 'Chennai', 4, '9946118887', NULL, NULL),
(18, 'Manoj', 'Kumar', 'manoj.kumar@company.com', 'System Admin', 30, 65000.00, NULL, '2020-03-02', 'Bengaluru', 4, NULL, '080-2142542', '080-4022212'),
(19, 'Tara', 'Singh', 'tara.singh@company.com', 'Software Developer', 30, 95000.00, NULL, '2018-09-17', 'Bengaluru', 4, NULL, NULL, '080-4023446'),
(20, 'Ajay', 'Patel', 'ajay.patel@company.com', 'Sales Executive', 40, 50000.00, 5000.00, '2021-01-18', 'Chennai', 5, '9847122220', '044-2158380', NULL),
(21, 'Ritu', 'Sharma', 'ritu.sharma@company.com', 'Sales Executive', 40, 52000.00, 6000.00, '2020-09-28', 'Chennai', 5, NULL, NULL, NULL),
(22, 'Bijoy', 'Thomas', 'bijoy.thomas@company.com', 'Sales Executive', 40, 48000.00, NULL, '2022-02-07', 'Delhi', 5, NULL, '011-2174218', NULL),
(23, 'Pooja', 'Reddy', 'pooja.reddy@company.com', 'Sales Executive', 40, 51000.00, 4500.00, '2023-06-12', 'Chennai', 5, '9633125553', NULL, '044-4028382'),
(24, 'Imran', 'Sheikh', 'imran.sheikh@company.com', 'Sales Associate', 40, 38000.00, NULL, '2024-01-08', 'Kochi', 5, NULL, '0484-2190056', '0484-4029616'),
(25, 'Nisha', 'Mathew', 'nisha.mathew@company.com', 'Content Writer', 50, 46000.00, NULL, '2022-11-21', 'Delhi', 6, '9946127775', NULL, NULL),
(26, 'Gokul', 'Raj', 'gokul.raj@company.com', 'SEO Specialist', 50, 55000.00, NULL, '2021-04-19', 'Delhi', 6, NULL, '011-2205894', '011-4032084'),
(27, 'Hema', 'Krishnan', 'hema.krishnan@company.com', 'Designer', 50, 53000.00, NULL, '2020-12-07', 'Kochi', 6, NULL, NULL, '0484-4033318'),
(28, 'Joel', 'Varghese', 'joel.varghese@company.com', 'Marketing Executive', 50, 49000.00, NULL, '2023-09-04', 'Bengaluru', 6, '9847131108', '080-2221732', NULL),
(29, 'Karthik', 'Subramanian', 'karthik.subramanian@company.com', 'Software Developer', 30, 82000.00, NULL, '2024-07-15', 'Kochi', 4, NULL, NULL, NULL),
(30, 'Salma', 'Beevi', 'salma.beevi@company.com', 'Data Analyst', 30, 70000.00, NULL, '2025-02-03', 'Bengaluru', 4, NULL, '080-2237570', NULL);

CREATE TABLE monthly_sales (
    sale_id     INT PRIMARY KEY,
    employee_id INT NOT NULL,
    sale_month  DATE,
    amount      DECIMAL(10,2),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO monthly_sales (sale_id, employee_id, sale_month, amount) VALUES
(1, 5, '2026-01-01', 60000.00),
(2, 5, '2026-02-01', 65000.00),
(3, 5, '2026-03-01', 70000.00),
(4, 5, '2026-04-01', 68000.00),
(5, 5, '2026-05-01', 72000.00),
(6, 5, '2026-06-01', 75000.00),
(7, 20, '2026-01-01', 48000.00),
(8, 20, '2026-02-01', 52000.00),
(9, 20, '2026-03-01', 50000.00),
(10, 20, '2026-04-01', 55000.00),
(11, 20, '2026-05-01', 53000.00),
(12, 20, '2026-06-01', 58000.00),
(13, 21, '2026-01-01', 52000.00),
(14, 21, '2026-02-01', 52000.00),
(15, 21, '2026-03-01', 56000.00),
(16, 21, '2026-04-01', 54000.00),
(17, 21, '2026-05-01', 60000.00),
(18, 21, '2026-06-01', 62000.00),
(19, 22, '2026-01-01', 40000.00),
(20, 22, '2026-02-01', 45000.00),
(21, 22, '2026-03-01', 45000.00),
(22, 22, '2026-04-01', 47000.00),
(23, 22, '2026-05-01', 50000.00),
(24, 22, '2026-06-01', 49000.00),
(25, 23, '2026-01-01', 42000.00),
(26, 23, '2026-02-01', 44000.00),
(27, 23, '2026-03-01', 46000.00),
(28, 23, '2026-04-01', 46000.00),
(29, 23, '2026-05-01', 48000.00),
(30, 23, '2026-06-01', 52000.00),
(31, 24, '2026-01-01', 30000.00),
(32, 24, '2026-02-01', 33000.00),
(33, 24, '2026-03-01', 36000.00),
(34, 24, '2026-04-01', 35000.00),
(35, 24, '2026-05-01', 38000.00),
(36, 24, '2026-06-01', 41000.00);

SELECT COUNT(*) FROM departments;    -- 6
SELECT COUNT(*) FROM employees;      -- 30
SELECT COUNT(*) FROM monthly_sales;  -- 36


DROP DATABASE IF EXISTS college_db;
CREATE DATABASE college_db;
USE college_db;

CREATE TABLE students (
    student_id     INT PRIMARY KEY,
    first_name     VARCHAR(30) NOT NULL,
    last_name      VARCHAR(30),
    gender         CHAR(1),
    date_of_birth  DATE,
    city           VARCHAR(30),
    department     VARCHAR(30),
    admission_year INT,
    percentage     DECIMAL(5,2),
    mobile         VARCHAR(15),
    home_phone     VARCHAR(15),
    guardian_phone VARCHAR(15)
);

INSERT INTO students
(student_id, first_name, last_name, gender, date_of_birth, city, department, admission_year, percentage, mobile, home_phone, guardian_phone) VALUES
(1, 'Aarav', 'Nair', 'M', '2004-03-12', 'Kochi', 'Computer Science', 2022, 82.50, '9946101111', '0484-2007919', NULL),
(2, 'Anjali', 'Menon', 'F', '2003-07-25', 'Thrissur', 'Computer Science', 2022, 91.20, NULL, NULL, NULL),
(3, 'Basil', 'Joseph', 'M', '2004-01-09', 'Kochi', 'Electronics', 2022, 68.40, NULL, '0484-2023757', NULL),
(4, 'Devika', 'Raj', 'F', '2004-11-30', 'Kozhikode', 'Commerce', 2022, 74.00, '9847104444', NULL, '9946205428'),
(5, 'Eldho', 'Paul', 'M', '2003-05-18', 'Kochi', 'Mechanical', 2021, 59.80, NULL, '0484-2039595', '9745206785'),
(6, 'Fathima', 'Noor', 'F', '2004-09-02', 'Kozhikode', 'Computer Science', 2023, 88.60, '9745106666', NULL, NULL),
(7, 'Gautham', 'Krishna', 'M', '2004-04-14', 'Trivandrum', 'Electronics', 2023, 71.30, NULL, '0471-2055433', '9847209499'),
(8, 'Haritha', 'Das', 'F', '2003-12-21', 'Thrissur', 'Commerce', 2021, 79.90, NULL, NULL, '9946210856'),
(9, 'Irfan', 'Ahmed', 'M', '2004-06-07', 'Chennai', 'Mechanical', 2022, 63.50, '9946109999', '044-2071271', NULL),
(10, 'Jisha', 'Mathew', 'F', '2004-02-16', 'Kochi', 'Computer Science', 2023, 85.00, NULL, NULL, NULL),
(11, 'Karan', 'Mehta', 'M', '2003-08-29', 'Bengaluru', 'Computer Science', 2021, 93.40, NULL, '080-2087109', NULL),
(12, 'Lekha', 'Suresh', 'F', '2004-10-11', 'Trivandrum', 'Commerce', 2023, 66.70, '9847113332', NULL, '9946216284'),
(13, 'Midhun', 'Babu', 'M', '2004-05-05', 'Thrissur', 'Electronics', 2022, 77.20, NULL, '0487-2102947', '9745217641'),
(14, 'Nandana', 'Varma', 'F', '2004-07-19', 'Kochi', 'Electronics', 2023, 84.10, '9745115554', NULL, NULL),
(15, 'Omar', 'Faizal', 'M', '2003-03-03', 'Kozhikode', 'Mechanical', 2021, 55.60, NULL, '0495-2118785', '9847220355'),
(16, 'Parvathy', 'Nair', 'F', '2004-12-08', 'Trivandrum', 'Computer Science', 2022, 89.30, NULL, NULL, '9946221712'),
(17, 'Rahul', 'Dev', 'M', '2004-01-27', 'Chennai', 'Commerce', 2022, 72.80, '9946118887', '044-2134623', NULL),
(18, 'Sandra', 'Thomas', 'F', '2004-08-13', 'Kochi', 'Commerce', 2023, 81.40, NULL, NULL, NULL),
(19, 'Tijo', 'George', 'M', '2003-10-06', 'Thrissur', 'Mechanical', 2021, 61.90, NULL, '0487-2150461', NULL),
(20, 'Uma', 'Maheswari', 'F', '2004-04-22', 'Chennai', 'Computer Science', 2023, 87.70, '9847122220', NULL, '9946227140'),
(21, 'Vishnu', 'Prasad', 'M', '2004-02-01', 'Kozhikode', 'Electronics', 2022, 69.50, NULL, '0495-2166299', '9745228497'),
(22, 'Yamini', 'Krishnan', 'F', '2003-09-15', 'Bengaluru', 'Electronics', 2021, 75.60, '9745124442', NULL, NULL),
(23, 'Zain', 'Abdul', 'M', '2004-11-04', 'Kochi', 'Computer Science', 2023, 80.20, NULL, '0484-2182137', '9847231211'),
(24, 'Alex', 'Sebastian', 'M', '2004-06-30', 'Trivandrum', 'Mechanical', 2022, 58.30, NULL, NULL, '9946232568'),
(25, 'Bhavana', 'Rao', 'F', '2004-03-25', 'Bengaluru', 'Commerce', 2022, 83.50, '9946127775', '080-2197975', NULL),
(26, 'Chandni', 'Pillai', 'F', '2004-09-17', 'Kochi', 'Commerce', 2023, 70.10, NULL, NULL, NULL),
(27, 'Dhanush', 'Kumar', 'M', '2003-06-11', 'Chennai', 'Computer Science', 2021, 90.80, NULL, '044-2213813', NULL),
(28, 'Emi', 'Joseph', 'F', '2004-05-29', 'Thrissur', 'Computer Science', 2022, 76.40, '9847131108', NULL, '9946237996'),
(29, 'Farhan', 'Basheer', 'M', '2004-07-08', 'Kozhikode', 'Mechanical', 2023, 64.20, NULL, '0495-2229651', '9745239353'),
(30, 'Gayathri', 'Nair', 'F', '2004-01-19', 'Kochi', 'Electronics', 2022, 86.90, '9745133330', NULL, NULL),
(31, 'Hari', 'Narayan', 'M', '2004-10-24', 'Trivandrum', 'Commerce', 2023, 73.60, NULL, '0471-2245489', '9847242067'),
(32, 'Ishita', 'Sen', 'F', '2004-12-31', 'Bengaluru', 'Computer Science', 2023, NULL, NULL, NULL, '9946243424'),
(33, 'Jerin', 'Varghese', 'M', '2005-02-10', 'Kochi', 'Mechanical', 2024, NULL, '9946136663', '0484-2261327', NULL),
(34, 'Kavya', 'Menon', 'F', '2005-03-20', 'Thrissur', 'Electronics', 2024, NULL, NULL, NULL, NULL),
(35, 'Liyana', 'Fathima', 'F', '2005-01-14', 'Kozhikode', 'Commerce', 2024, NULL, NULL, '0495-2277165', NULL),
(36, 'Mohan', 'Das', 'M', '2003-04-02', 'Chennai', 'Electronics', 2021, 67.80, '9847139996', NULL, '9946248852');

CREATE TABLE courses (
    course_id   INT PRIMARY KEY,
    course_name VARCHAR(40) NOT NULL,
    department  VARCHAR(30),
    credits     INT
);

INSERT INTO courses (course_id, course_name, department, credits) VALUES
(101, 'Database Systems',      'Computer Science', 4),
(102, 'Programming in Python', 'Computer Science', 4),
(103, 'Data Structures',       'Computer Science', 4),
(201, 'Digital Circuits',      'Electronics',      3),
(202, 'Microprocessors',       'Electronics',      3),
(301, 'Financial Accounting',  'Commerce',         3),
(302, 'Business Statistics',   'Commerce',         3),
(401, 'Thermodynamics',        'Mechanical',       4);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id    INT NOT NULL,
    course_id     INT NOT NULL,
    marks         INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

INSERT INTO enrollments (enrollment_id, student_id, course_id, marks) VALUES
(1, 1, 101, 78),
(2, 1, 102, 85),
(3, 2, 101, 92),
(4, 2, 103, 88),
(5, 6, 101, 81),
(6, 6, 102, 90),
(7, 10, 102, 84),
(8, 10, 103, 79),
(9, 11, 101, 95),
(10, 11, 103, 91),
(11, 16, 102, 87),
(12, 20, 101, 83),
(13, 23, 103, 74),
(14, 27, 101, 93),
(15, 28, 102, 76),
(16, 32, 101, NULL),
(17, 3, 201, 65),
(18, 3, 202, 70),
(19, 7, 201, 72),
(20, 13, 202, 78),
(21, 14, 201, 85),
(22, 14, 202, 82),
(23, 21, 201, 68),
(24, 22, 202, 77),
(25, 30, 201, 88),
(26, 34, 201, NULL),
(27, 4, 301, 75),
(28, 8, 302, 80),
(29, 12, 301, 64),
(30, 17, 302, 71),
(31, 18, 301, 82),
(32, 25, 301, 84),
(33, 26, 302, 69),
(34, 31, 301, 72),
(35, 5, 401, 58),
(36, 9, 401, 62),
(37, 15, 401, 54),
(38, 19, 401, 60),
(39, 24, 401, 57),
(40, 29, 401, 66);

CREATE TABLE semester_results (
    student_id INT NOT NULL,
    semester   INT NOT NULL,
    gpa        DECIMAL(3,1),
    PRIMARY KEY (student_id, semester),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO semester_results (student_id, semester, gpa) VALUES
(1, 1, 8.0),
(1, 2, 7.8),
(1, 3, 8.4),
(2, 1, 8.6),
(2, 2, 9.2),
(2, 3, 9.0),
(3, 1, 6.3),
(3, 2, 6.8),
(3, 3, 6.3),
(4, 1, 7.3),
(4, 2, 6.9),
(4, 3, 6.9),
(5, 1, 5.9),
(5, 2, 6.4),
(5, 3, 5.5),
(5, 4, 5.6),
(6, 1, 9.0),
(6, 2, 9.4),
(7, 1, 7.2),
(7, 2, 7.0),
(8, 1, 8.6),
(8, 2, 7.4),
(8, 3, 8.4),
(8, 4, 7.7),
(9, 1, 5.9),
(9, 2, 5.9),
(9, 3, 6.1),
(10, 1, 8.9),
(10, 2, 8.1),
(11, 1, 9.4),
(11, 2, 9.5),
(11, 3, 9.2),
(11, 4, 9.4),
(12, 1, 6.1),
(12, 2, 6.1),
(13, 1, 7.4),
(13, 2, 7.9),
(13, 3, 7.6),
(14, 1, 8.2),
(14, 2, 8.5),
(15, 1, 5.5),
(15, 2, 5.3),
(15, 3, 5.9),
(15, 4, 5.8),
(16, 1, 8.6),
(16, 2, 9.0),
(16, 3, 9.0),
(17, 1, 7.7),
(17, 2, 7.6),
(17, 3, 7.0),
(18, 1, 8.7),
(18, 2, 7.7),
(19, 1, 6.1),
(19, 2, 6.5),
(19, 3, 5.8),
(19, 4, 6.2),
(20, 1, 8.2),
(20, 2, 9.0),
(21, 1, 7.3),
(21, 2, 7.0),
(21, 3, 7.4),
(22, 1, 7.3),
(22, 2, 7.8),
(22, 3, 7.7),
(22, 4, 7.7),
(23, 1, 8.0),
(23, 2, 8.4),
(24, 1, 6.4),
(24, 2, 5.8),
(24, 3, 6.0),
(25, 1, 7.8),
(25, 2, 8.6),
(25, 3, 8.5),
(26, 1, 7.6),
(26, 2, 7.4),
(27, 1, 8.8),
(27, 2, 8.9),
(27, 3, 9.3),
(27, 4, 8.5),
(28, 1, 7.6),
(28, 2, 7.2),
(28, 3, 7.2),
(29, 1, 5.9),
(29, 2, 6.7),
(30, 1, 8.2),
(30, 2, 8.4),
(30, 3, 8.6),
(31, 1, 7.8),
(31, 2, 6.9),
(36, 1, 6.7),
(36, 2, 6.8),
(36, 3, 7.2),
(36, 4, 7.2);

SELECT COUNT(*) FROM students;          -- 36
SELECT COUNT(*) FROM courses;           -- 8
SELECT COUNT(*) FROM enrollments;       -- 40
SELECT COUNT(*) FROM semester_results;  -- 93