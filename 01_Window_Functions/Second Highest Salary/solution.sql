-- Platform: DataLemur
-- Problem URL: https://datalemur.com/questions/sql-second-highest-salary
-- Difficulty: Medium
-- Concept: Window Functions (DENSE_RANK)

-- Solution 1
SELECT 
  MAX(salary) AS second_highest_salary
FROM employee
WHERE 
  salary < (SELECT MAX(salary) FROM employee);


-- Solution 2
WITH ranked_salaries_cte AS (
  SELECT 
    salary,
    -- DENSE_RANK ensures duplicate salaries get the exact same rank
    DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
  FROM employee
)

SELECT
    DISTINCT salary AS second_highest_salary
FROM ranked_salaries_cte
WHERE salary_rank = 2;

