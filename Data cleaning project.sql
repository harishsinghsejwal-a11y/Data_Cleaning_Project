-- ============================================
-- PRACTICE DATABASE: Employee / User Data
-- ============================================

-- 1. DEPARTMENTS TABLE
CREATE TABLE departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location        VARCHAR(100),
    budget          DECIMAL(12, 2)
);

INSERT INTO departments VALUES
(1,  'Engineering',       'Bangalore',  5000000.00),
(2,  'Product',           'Remote',     3000000.00),
(3,  'Design',            'Mumbai',     2000000.00),
(4,  'Data Science',      'Hyderabad',  4000000.00),
(5,  'DevOps',            'Remote',     3500000.00),
(6,  'Human Resources',   'Delhi',      1500000.00),
(7,  'Finance',           'Delhi',      2500000.00),
(8,  'Marketing',         'Mumbai',     1800000.00);


-- 2. USERS / EMPLOYEES TABLE
CREATE TABLE employees (
    employee_id     INT PRIMARY KEY,
    first_name      VARCHAR(50)  NOT NULL,
    last_name       VARCHAR(50)  NOT NULL,
    email           VARCHAR(100) UNIQUE NOT NULL,
    phone           VARCHAR(15),
    hire_date       DATE,
    job_title       VARCHAR(100),
    department_id   INT REFERENCES departments(department_id),
    manager_id      INT REFERENCES employees(employee_id),
    salary          DECIMAL(10, 2),
    employment_type VARCHAR(20) CHECK (employment_type IN ('Full-time','Part-time','Contract','Intern')),
    is_remote       BOOLEAN DEFAULT FALSE,
    city            VARCHAR(100),
    country         VARCHAR(50)  DEFAULT 'India',
    status          VARCHAR(20)  CHECK (status IN ('Active','Inactive','On Leave')) DEFAULT 'Active'
);

INSERT INTO employees VALUES
(1,  'Arjun',    'Sharma',    'arjun.sharma@company.com',    '9876543210', '2019-03-15', 'Engineering Manager',    1, NULL, 180000.00, 'Full-time',  FALSE, 'Bangalore',  'India', 'Active'),
(2,  'Priya',    'Verma',     'priya.verma@company.com',     '9876500001', '2020-06-01', 'Senior Backend Dev',     1, 1,    140000.00, 'Full-time',  TRUE,  'Remote',     'India', 'Active'),
(3,  'Rahul',    'Nair',      'rahul.nair@company.com',      '9876500002', '2021-01-10', 'Backend Developer',      1, 1,    110000.00, 'Full-time',  TRUE,  'Kochi',      'India', 'Active'),
(4,  'Sneha',    'Patel',     'sneha.patel@company.com',     '9876500003', '2022-07-20', 'Junior Backend Dev',     1, 2,    75000.00,  'Full-time',  FALSE, 'Bangalore',  'India', 'Active'),
(5,  'Vikram',   'Rao',       'vikram.rao@company.com',      '9876500004', '2020-09-05', 'DevOps Engineer',        5, NULL, 130000.00, 'Full-time',  TRUE,  'Remote',     'India', 'Active'),
(6,  'Ananya',   'Iyer',      'ananya.iyer@company.com',     '9876500005', '2021-11-15', 'Data Scientist',         4, NULL, 150000.00, 'Full-time',  TRUE,  'Hyderabad',  'India', 'Active'),
(7,  'Karan',    'Mehta',     'karan.mehta@company.com',     '9876500006', '2023-01-03', 'ML Engineer',            4, 6,    120000.00, 'Full-time',  TRUE,  'Remote',     'India', 'Active'),
(8,  'Divya',    'Singh',     'divya.singh@company.com',     '9876500007', '2019-08-22', 'Product Manager',        2, NULL, 160000.00, 'Full-time',  FALSE, 'Mumbai',     'India', 'Active'),
(9,  'Rohan',    'Gupta',     'rohan.gupta@company.com',     '9876500008', '2022-03-30', 'UI/UX Designer',         3, NULL, 95000.00,  'Full-time',  FALSE, 'Mumbai',     'India', 'Active'),
(10, 'Meera',    'Joshi',     'meera.joshi@company.com',     '9876500009', '2020-12-01', 'HR Manager',             6, NULL, 100000.00, 'Full-time',  FALSE, 'Delhi',      'India', 'Active'),
(11, 'Aditya',   'Kumar',     'aditya.kumar@company.com',    '9876500010', '2021-05-14', 'Finance Analyst',        7, NULL, 90000.00,  'Full-time',  FALSE, 'Delhi',      'India', 'Active'),
(12, 'Pooja',    'Reddy',     'pooja.reddy@company.com',     '9876500011', '2023-06-01', 'Backend Intern',         1, 2,    25000.00,  'Intern',     TRUE,  'Bangalore',  'India', 'Active'),
(13, 'Nikhil',   'Desai',     'nikhil.desai@company.com',    '9876500012', '2022-10-10', 'Marketing Lead',         8, NULL, 105000.00, 'Full-time',  FALSE, 'Mumbai',     'India', 'Active'),
(14, 'Shreya',   'Bose',      'shreya.bose@company.com',     '9876500013', '2020-02-28', 'Senior DevOps',          5, 5,    145000.00, 'Full-time',  TRUE,  'Remote',     'India', 'Active'),
(15, 'Amit',     'Tiwari',    'amit.tiwari@company.com',     '9876500014', '2018-07-01', 'CTO',                    1, NULL, 350000.00, 'Full-time',  FALSE, 'Bangalore',  'India', 'Active'),
(16, 'Ishaan',   'Chopra',    'ishaan.chopra@company.com',   '9876500015', '2023-09-01', 'Contract Dev',           1, 1,    85000.00,  'Contract',   TRUE,  'Pune',       'India', 'Active'),
(17, 'Kavya',    'Menon',     'kavya.menon@company.com',     '9876500016', '2021-04-15', 'Data Analyst',           4, 6,    98000.00,  'Full-time',  TRUE,  'Chennai',    'India', 'On Leave'),
(18, 'Siddharth','Malhotra',  'sid.malhotra@company.com',    '9876500017', '2019-11-20', 'Backend Developer',      1, 1,    115000.00, 'Full-time',  FALSE, 'Bangalore',  'India', 'Inactive'),
(19, 'Tanvi',    'Shah',      'tanvi.shah@company.com',      '9876500018', '2022-08-08', 'Product Analyst',        2, 8,    88000.00,  'Full-time',  FALSE, 'Mumbai',     'India', 'Active'),
(20, 'Deepak',   'Pillai',    'deepak.pillai@company.com',   '9876500019', '2023-03-20', 'Cloud Architect',        5, 5,    170000.00, 'Full-time',  TRUE,  'Remote',     'India', 'Active');

CREATE TABLE managers (
    manager_id      INT PRIMARY KEY REFERENCES employees(employee_id),
    team_size       INT,
    management_level VARCHAR(20) CHECK (management_level IN ('Team Lead', 'Mid Management', 'Senior Management', 'C-Level')),
    reports_to      INT REFERENCES managers(manager_id)
);

INSERT INTO managers VALUES
(15, 12, 'C-Level',          NULL),   -- Amit Tiwari (CTO) - top of hierarchy
(1,   6, 'Senior Management', 15),    -- Arjun Sharma reports to CTO
(8,   2, 'Mid Management',    15),    -- Divya Singh reports to CTO
(5,   2, 'Mid Management',    15),    -- Vikram Rao reports to CTO
(6,   2, 'Mid Management',    15),    -- Ananya Iyer reports to CTO
(2,   2, 'Team Lead',          1),    -- Priya Verma reports to Arjun
(10,  0, 'Mid Management',    15),    -- Meera Joshi (HR)
(11,  0, 'Mid Management',    15);    -- Aditya Kumar (Finance)

-- 3. SKILLS TABLE
CREATE TABLE skills (
    skill_id   INT PRIMARY KEY,
    skill_name VARCHAR(50) UNIQUE NOT NULL,
    category   VARCHAR(50)
);

INSERT INTO skills VALUES
(1,  'Python',       'Programming'),
(2,  'Java',         'Programming'),
(3,  'Node.js',      'Programming'),
(4,  'SQL',          'Database'),
(5,  'PostgreSQL',   'Database'),
(6,  'MongoDB',      'Database'),
(7,  'Redis',        'Database'),
(8,  'Docker',       'DevOps'),
(9,  'Kubernetes',   'DevOps'),
(10, 'AWS',          'Cloud'),
(11, 'GCP',          'Cloud'),
(12, 'REST APIs',    'Backend'),
(13, 'GraphQL',      'Backend'),
(14, 'React',        'Frontend'),
(15, 'Figma',        'Design'),
(16, 'TensorFlow',   'ML/AI'),
(17, 'Spark',        'Data'),
(18, 'Tableau',      'Data');


-- 4. EMPLOYEE SKILLS (MANY-TO-MANY)
CREATE TABLE employee_skills (
    employee_id   INT REFERENCES employees(employee_id),
    skill_id      INT REFERENCES skills(skill_id),
    proficiency   VARCHAR(20) CHECK (proficiency IN ('Beginner','Intermediate','Advanced','Expert')),
    PRIMARY KEY (employee_id, skill_id)
);

INSERT INTO employee_skills VALUES
(2,  1,  'Expert'),
(2,  3,  'Advanced'),
(2,  5,  'Advanced'),
(2,  12, 'Expert'),
(3,  2,  'Advanced'),
(3,  4,  'Intermediate'),
(3,  12, 'Advanced'),
(4,  3,  'Intermediate'),
(4,  6,  'Beginner'),
(5,  8,  'Expert'),
(5,  9,  'Advanced'),
(5,  10, 'Expert'),
(6,  1,  'Expert'),
(6,  16, 'Advanced'),
(6,  17, 'Advanced'),
(7,  1,  'Advanced'),
(7,  16, 'Intermediate'),
(14, 8,  'Expert'),
(14, 9,  'Expert'),
(14, 11, 'Advanced'),
(20, 10, 'Expert'),
(20, 9,  'Advanced'),
(20, 8,  'Advanced');


-- 5. SALARIES HISTORY TABLE
CREATE TABLE salary_history (
    history_id    INT PRIMARY KEY,
    employee_id   INT REFERENCES employees(employee_id),
    old_salary    DECIMAL(10,2),
    new_salary    DECIMAL(10,2),
    change_date   DATE,
    reason        VARCHAR(100)
);

INSERT INTO salary_history VALUES
(1,  2,  110000, 125000, '2021-06-01', 'Annual Appraisal'),
(2,  2,  125000, 140000, '2023-06-01', 'Promotion'),
(3,  3,  90000,  110000, '2022-06-01', 'Annual Appraisal'),
(4,  5,  110000, 130000, '2022-01-01', 'Market Correction'),
(5,  6,  130000, 150000, '2023-06-01', 'Annual Appraisal'),
(6,  8,  140000, 160000, '2022-08-01', 'Promotion'),
(7,  14, 120000, 145000, '2023-01-01', 'Annual Appraisal'),
(8,  15, 300000, 350000, '2023-04-01', 'Role Upgrade');


-- ============================================
-- PRACTICE QUERIES (uncomment to try)
-- ============================================

-- Q1: List all active remote employees with their department
SELECT e.first_name, e.last_name, e.job_title, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
 WHERE e.is_remote = TRUE AND e.status = 'Active';

-- Q2: Average salary per department
SELECT d.department_name, ROUND(AVG(e.salary), 2) AS avg_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY avg_salary DESC;

-- Q3: Employees and their skills (with proficiency)
SELECT e.first_name, e.last_name, s.skill_name, es.proficiency
FROM employees e
JOIN employee_skills es ON e.employee_id = es.employee_id
JOIN skills s ON es.skill_id = s.skill_id
ORDER BY e.first_name;

-- Q4: Employees who got a raise and by how much
SELECT e.first_name, e.last_name, sh.old_salary, sh.new_salary,
        (sh.new_salary - sh.old_salary) AS raise_amount, sh.reason
FROM salary_history sh
JOIN employees e ON sh.employee_id = e.employee_id
ORDER BY raise_amount DESC;

-- Q5: Find managers and their direct reports
SELECT m.first_name || ' ' || m.last_name AS manager,
        e.first_name || ' ' || e.last_name AS employee,
        e.job_title
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id;

select * from departments;

-- 1.List all employees with their department name and city.
select e.first_name, e.last_name, d.department_name, e.city 
from departments d join employees e 
on d.department_id = e.department_id;
--  2.Find all remote employees and their job titles.
select e.first_name, e.last_name, e.is_remote as remote, d.department_name from departments d join employees e
on d.department_id = e.department_id;
-- 3.Which departments are located in Delhi?
select department_name from departments where location = 'Delhi' ;
-- 4.Show all employees who joined after 2022.
select first_name, hire_date from employees where hire_date > 2022;
-- 5.List employees whose salary is above ₹1,00,000.
select first_name, last_name, salary from employees where salary > 100000;

--  6.Find the average salary per department, sorted highest to lowest.
select d.department_name ,avg(e.salary) as 'avg salary'
from departments d join employees e on d.department_id = e.department_id
 group by department_name order by 'avg salary' desc;
-- 7. Which employees have never had a salary history record?
select * from employees where salary < 0;
select * from employees where salary is null;
-- 8. List all employees along with their manager's name.
select  e.first_name, e.last_name, m.first_name as manager_name from employees e join employees m 
on e.manager_id = m.employee_id;
select * from managers; 
select * from employees;
-- 9. Find employees with more than 2 skills listed.

    select e.first_name, e.last_name, count(s.skill_name) as `skill count`  from employees e 
     join employee_skills em on e.employee_id = em.employee_id
     join skills s on em.skill_id = s.skill_id group by e.first_name, e.last_name having count(s.skill_name) >= 2 order by count(s.skill_name) desc ;

-- 10. Show the total salary budget consumed vs. allocated per department.
       
       
       with budget as (
       select d.department_name, d.budget, sum(e.salary) as `salary budget consumed` from employees e 
       join departments d on e.department_id = d.department_id
       group by d.department_name, d.budget
       )
       
       select department_name, budget, `salary budget consumed`, (budget - `salary budget consumed`) as `Remaining budget`
       from budget
       ;
       


--  11. Rank employees within each department by salary using window functions.
select * from employees;
      select first_name, last_name, salary, row_number() over(order by salary desc)
      as salry_rank
      from employees;

--  12. Find the employee(s) with the highest salary increase (%) across their salary history.
 select first_name, last_name, salary, old_salary, 
 round(((salary - old_salary)/old_salary)*100,2) as salary_increase 
 from employees e 
 join salary_history s on e.employee_id = s.employee_id;


--  13. List all employees who have both Docker and Kubernetes skills at Advanced level or above.

WITH Skills AS (
    SELECT 
        e.employee_id,
        e.first_name,
        s.skill_name,
        es.proficiency
    FROM employees e
    JOIN employee_skills es 
        ON e.employee_id = es.employee_id
    JOIN skills s 
        ON s.skill_id = es.skill_id
    WHERE s.skill_id IN (8, 9)
      AND es.proficiency IN ('Advanced', 'Expert')
)

SELECT 
    employee_id,
    first_name
FROM Skills
GROUP BY employee_id, first_name
HAVING COUNT(DISTINCT skill_name) = 2;

 
--  14. For each manager, show the count and average salary of their direct reports.

SELECT 
    m.employee_id,
    m.first_name AS manager_name,
    COUNT(e.employee_id) AS total_reports,
    AVG(e.salary) AS avg_salary
FROM employees m
JOIN employees e
    ON m.employee_id = e.manager_id
GROUP BY m.employee_id, m.first_name;


--  15. Identify departments where the combined employee salaries exceed the department budget.
         
         select department_name, budget, sum(salary) as `Total salary` from departments d 
         join employees e on d.department_id = e.department_id
         group by department_name, budget having sum(salary) > budget;





