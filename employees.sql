USE aversion;

CREATE TABLE employees (
    emp_id       INT PRIMARY KEY,
    name         VARCHAR(50),
    department   VARCHAR(30),
    salary       DECIMAL(10,2),
    hire_date    DATE,
    city         VARCHAR(30),
    manager_id   INT,
    job_title    VARCHAR(40),
    experience_years INT,
    gender       VARCHAR(10)
);

CREATE TABLE departments (
    dept_name   VARCHAR(30),
    dept_head   VARCHAR(50),
    budget      DECIMAL(12,2)
);

INSERT INTO employees VALUES
(1,  'Aparna Gokhale',  'Analytics',   52000, '2023-01-15', 'Pune',      5,  'Data Analyst',    2,  'Female'),
(2,  'Rohan Mehta',    'Analytics',   68000, '2022-03-10', 'Pune',      5,  'Senior Analyst',  4,  'Male'),
(3,  'Sneha Kulkarni', 'HR',          45000, '2023-06-01', 'Pune',      7,  'HR Executive',    1,  'Female'),
(4,  'Amit Sharma',    'Finance',     72000, '2021-08-20', 'Mumbai',    7,  'Finance Manager', 6,  'Male'),
(5,  'Priya Desai',    'Analytics',   55000, '2023-02-28', 'Pune',      5,  'Data Analyst',    2,  'Female'),
(6,  'Vikram Joshi',   'Finance',     90000, '2020-11-05', 'Mumbai',    NULL,'Finance Head',   8,  'Male'),
(7,  'Kavita Nair',    'HR',          48000, '2022-09-15', 'Pune',      3,  'HR Manager',      3,  'Female'),
(8,  'Suresh Patil',   'Technology',  85000, '2019-04-12', 'Pune',      NULL,'Tech Director',  10, 'Male'),
(9,  'Neha Singh',     'Technology',  62000, '2022-07-22', 'Delhi',     8,  'Developer',       3,  'Female'),
(10, 'Rahul Gupta',    'Analytics',   58000, '2023-05-10', 'Pune',      5,  'BI Analyst',      3,  'Male'),
(11, 'Meera Pillai',   'Marketing',   44000, '2024-01-08', 'Pune',      2,  'Marketing Exec',  2,  'Female'),
(12, 'Arun Kumar',     'Technology',  78000, '2021-03-25', 'Pune',      8,  'Senior Dev',      5,  'Male'),
(13, 'Divya Rao',      'Analytics',   50000, '2023-08-14', 'Pune',      5,  'Data Analyst',    2,  'Female'),
(14, 'Sanjay Pawar',   'Finance',     66000, '2022-12-01', 'Mumbai',    4,  'Finance Analyst', 4,  'Male'),
(15, 'Pooja Wagh',     'HR',          42000, '2024-02-20', 'Pune',      7,  'HR Executive',    1,  'Female');

INSERT INTO departments VALUES
('Analytics',  'Rohan Mehta',    500000),
('HR',         'Kavita Nair',    300000),
('Finance',    'Vikram Joshi',   800000),
('Technology', 'Suresh Patil',   1200000),
('Marketing',  'Meera Pillai',   250000);

SELECT * FROM employees;

SELECT * FROM departments;

SELECT name,department,salary FROM employees;

-- Write the records of the employees from Pune and whose salary is more than 50k. 
SELECT name, department, salary
FROM employees
WHERE city = "Pune" AND salary > 50000;

-- Give the records of the employees who are working in any of these two depts - Analytics or Technology. 
SELECT name, department, salary
FROM employees
WHERE department = "Analytics" OR department= "Technology";

-- List employees from highest to lowest salary. 
SELECT name, salary
FROM employees
ORDER BY salary DESC;

-- Show only Top 5 Highest paid employees. 
SELECT name, salary
FROM employees
ORDER BY salary DESC 
LIMIT 5;

-- Find employees with no manager. 
SELECT name 
FROM employees
WHERE manager_id IS NULL;

-- Find employees earning between 50K - 75K. 
SELECT name, salary
FROM employees
WHERE salary BETWEEN 50000 AND 75000
ORDER BY salary DESC;

-- Fetch the employees from 'Analytics', 'Technology', 'Finance' department.
SELECT name, department, experience_years 
FROM employees
WHERE department IN ('Analytics', 'Technology', 'Finance')
ORDER BY department;

-- USE OF STRING FUNCTIONS
SELECT 
	name,
    UPPER(name) AS name_uppercase,
    LOWER(department) AS dept_lowercase,
    LENGTH(name) AS name_length,
    CONCAT(name, " ", job_title) AS name_designation
FROM employees;

-- Analyze employee tenure by extracting hire date components and calculating how long each employee has been with the company. 
-- USE OF DATEDIFF()

SELECT 
	name,
    hire_date,
    YEAR(hire_date)  AS hire_year,
    MONTH(hire_date)  AS hire_month,
    DATEDIFF(CURDATE(), hire_date)  AS days_at_company,
    ROUND(DATEDIFF(CURDATE(),hire_date) / 365, 1)  AS years_at_company
FROM employees
ORDER BY hire_date; 

-- Classify employees into experience levels (Junior, Mid, Senior) based on their tenure in the company. 
SELECT
	name,
    hire_date,
    ROUND(DATEDIFF(CURDATE(),hire_date) / 365,1) AS years_at_company,
    CASE 
		WHEN ROUND(DATEDIFF(CURDATE(),hire_date) / 365,1) < 2 THEN "junior"
        WHEN ROUND(DATEDIFF(CURDATE(),hire_date) / 365,1) < 5 THEN "mid"
        ELSE "senior"
	END AS experience_level
FROM employees
ORDER BY years_at_company DESC;

-- or

WITH emp_experience_data AS (
	SELECT
		name,
        hire_date,
        ROUND(DATEDIFF(CURDATE(), hire_date) / 365, 1) AS years_at_company
	FROM employees
)
SELECT 
	name,
    hire_date,
    years_at_company,
    CASE
		WHEN years_at_company < 2 THEN "Junior"
        WHEN years_at_company < 5 THEN "Mid"
        ELSE "Senior"
	END AS experience_level
FROM emp_experience_data
ORDER BY years_at_company DESC;

-- create new category column based on conditions. 
SELECT name, salary,
	CASE 
		WHEN salary >= 80000 THEN "High"
		WHEN salary >= 55000 THEN "Medium"
		ELSE "Entry Level"
	END AS salary_band 
FROM employees
ORDER BY salary DESC;

-- Find employees who earn more than average salary. 
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;

-- Find the department with the highest average salary. 
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) = (SELECT MAX(avg_salary) FROM (
	SELECT department, AVG(salary) AS avg_salary
	FROM employees
	GROUP BY department) AS dept_avg
);

-- or

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
ORDER BY avg_salary DESC
LIMIT 1;

 /* The HR Manager wants to identify high performers in each department. 
 specifically employees who earn MORE than their own department's average salary. 
 Show how much above the average each person earns, sorted by the biggest difference first.
 */
 
SELECT 
	e.name,
    e.department,
    e.salary,
    ROUND(avg_sal.dept_avg,0) AS dept_avg_sal,
    e.salary -  ROUND(avg_sal.dept_avg,0) AS diff_above_avg_sal
FROM employees e
JOIN (
	SELECT department, AVG(salary) AS dept_avg
	FROM employees
	GROUP BY department ) AS avg_sal
ON e.department = avg_sal.department
WHERE e.salary > avg_sal.dept_avg
ORDER BY diff_above_avg_sal DESC; 
    

/* The HR Manager wants to identify which departments are consuming the highest salary budget 
 specifically departments where the total salary cost exceeds ₹1,50,000 per month. 
For those departments, show the headcount, average salary, and total cost sorted by highest average salary first. */
-- USE OF CTE

WITH dept_stats AS (
	SELECT department,
    COUNT(*) AS headcount,
    ROUND(AVG(salary),0) AS avg_salary,
    ROUND(SUM(salary),0) AS total_cost
    FROM employees
    GROUP BY department
),
high_cost_dept AS (
	SELECT *
    FROM dept_stats
    WHERE total_cost > 150000
)
SELECT *
FROM high_cost_dept
ORDER BY avg_salary DESC;

-- The HR Manager wants to see a numbered list of employees within each department, ranked from highest to lowest salary.
-- USE OF ROW_NEMBER()
SELECT 
	name,
    department,
    salary,
    ROW_NUMBER () OVER (
		PARTITION BY department
        ORDER BY salary DESC
	) AS rank_in_dept
FROM employees;

/* The Finance Director wants to know who the highest paid employee is in each department. Show only the top earner from each department 
their name, department, and salary.*/
-- USE OF CTE, RANK()

WITH ranked AS (
	SELECT 
		name,
        department,
        salary,
        RANK () OVER (
			PARTITION BY department
            ORDER BY salary DESC
		) AS rank_dept
	FROM employees
)
SELECT name, department, salary 
FROM ranked
WHERE rank_dept = 1;

-- Rank employees based on salary both across the entire company and within each department. 

SELECT 
	name,
    department,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS company_rank,
    DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS dept_rank
FROM employees;

-- Find highest paid employee per department. 

WITH ranked AS (
	SELECT 
		name,
		department,
		salary,
		DENSE_RANK() OVER (ORDER BY salary DESC) AS company_rank,
		DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS dept_rank
	FROM employees
)       
SELECT * FROM ranked
WHERE dept_rank = 1
ORDER BY salary DESC;


-- Divide employees into 4 salary quartiles and label them (Top 25%, Upper-Mid, Lower-Mid, Bottom 25%) based on salary. 

WITH salary_quartiles AS (
	SELECT
		name,
        department,
        salary,
        NTILE(4) OVER (ORDER BY salary DESC) AS sal_quar
	FROM employees
)
SELECT
	name,
    department,
    salary,
    sal_quar,
    CASE
		WHEN sal_quar = 1 THEN "Top 25%"
        WHEN sal_quar = 2 THEN "Upper-Mid"
        WHEN sal_quar = 3 THEN "Lower-Mid"
        ELSE "Bottom 25%"
	END AS sal_labeling
FROM salary_quartiles
ORDER BY salary DESC;
	

-- Calculate the cumulative (running) total of salary cost over time, based on employees hiring dates.
-- USE SUM() OVER

SELECT 
	name,
    salary,
    hire_date,
    SUM(salary) OVER (
		ORDER BY hire_date
	) AS running_total_salary_cost
FROM employees
ORDER BY hire_date;

-- Department wise running total. 
SELECT 
	name,
    department,
    salary,
    hire_date,
    SUM(salary) OVER (
		PARTITION BY department
        ORDER BY hire_date
    ) AS running_total_salary_cost
FROM employees;

-- Within each department, compare each employee’s salary with the previous employee’s salary (based on salary order) and calculate the difference. 
-- USE OF LAG()
SELECT 
	name, 
    department,
    salary,
    LAG(salary) OVER (
		PARTITION BY department
        ORDER BY salary
    ) AS prev_salary,
    salary - LAG(salary) OVER(
		PARTITION BY department
        ORDER BY salary
    ) AS salary_diff
FROM employees;

-- produces a complete department-wise business report . 
WITH department_summary AS (
	SELECT
		department,
        COUNT(*) AS total_employees,
        ROUND(AVG(salary), 0) AS avg_salary,
        MAX(salary) AS max_salary,
        MIN(salary) AS min_salary,
        SUM(salary) AS total_cost_salary,
        ROUND(AVG(experience_years), 1 ) AS avg_experience_years
	FROM employees 
    GROUP BY department
),
ranked AS (
	SELECT *,
		DENSE_RANK() OVER (ORDER BY avg_salary DESC) AS salary_rank,
		DENSE_RANK() OVER (ORDER BY total_employees) AS size_rank
	FROM department_summary
)
SELECT 
	department,
    total_employees,
    avg_salary,
    max_salary,
    min_salary,
    total_cost_salary,
    avg_experience_years,
    salary_rank,
    size_rank,
    CASE
		WHEN avg_salary >= 70000 THEN "High Paying"
		WHEN avg_salary >= 50000 THEN "Medium Paying"
		ELSE "Low Paying" END AS salary_category
FROM ranked
ORDER BY salary_rank;