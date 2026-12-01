# 1. Calculate the average salary of employees whose name starts with the first letter of your name.


SELECT AVG(salary) AS Avg_Salary
FROM Employee
WHERE name LIKE 'S%';

# 2. Find the total budget of departments where budget is greater than (last 3 digits of your roll × 100).

Calculation: 366 × 100 = 36600

SELECT SUM(budget) AS Total_Budget
FROM Department
WHERE budget > 36600;

# 3. Find the lowest and highest salaries among employees whose salary is greater than (sum of all digits of your roll number).


SELECT MIN(salary) AS Min_Salary, MAX(salary) AS Max_Salary
FROM Employee
WHERE salary > 24;


# 4. Count the number of employees whose name length is equal to the number of letters in your name.

SELECT COUNT(emp_id) AS Emp_Count
FROM Employee
WHERE LENGTH(name) = 6;


# 5. Find the minimum salary of each department and display only those departments whose minimum salary is ≥ (last 2 digits of your roll × 1000).

Calculation: 66 × 1000 = 66000

SELECT dept_id, MIN(salary) AS min_salary
FROM Employee
GROUP BY dept_id
HAVING MIN(salary) >= 66000;


# 6. Find employees who earn more than (last digit of your roll × 10000).

SELECT name, salary
FROM Employee
WHERE salary > 60000;


# 7. Find departments where the average salary is above (last 3 digits of your roll × 10).

SELECT dept_name
FROM Department
WHERE dept_id IN (SELECT dept_id FROM Employee GROUP BY dept_id
HAVING AVG(salary) > 3660);


# 8. Find employees with salary greater than ANY salary in the department equal to your roll's last digit (if last digit \> 4 or 0, use 4).

SELECT name, salary
FROM Employee
WHERE salary > ANY (SELECT salary FROM Employee WHERE dept_id = 4);

# 9. Find employees with salary greater than ALL salaries in the department equal to the length of your name (if length \> 4, use 4).

Name, salary
FROM Employee
WHERE salary > ALL (SELECT salary FROM Employee WHERE dept_id = 4);


