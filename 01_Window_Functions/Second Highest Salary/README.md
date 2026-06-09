# Second Highest Salary (DataLemur Medium)

## Problem Description
Given an `employee` table containing salary information, determine the second highest salary among all employees. If multiple employees share the same second highest salary, display the value only once.

### Input Schema
| Column Name | Type | Description |
| :--- | :--- | :--- |
| employee_id | integer | The unique ID of the employee. |
| name | string | The name of the employee. |
| salary | integer | The salary of the employee. |
| department_id | integer | The department ID of the employee. |

---
## Architectural Write-up

I isolated and ranked individual salary bands by implementing a modular Common Table Expression (CTE) to keep the query readable and separate the ranking logic from the final filtering layer.
Instead of using a basic `RANK()` function, I utilized `DENSE_RANK() OVER (ORDER BY salary DESC)` to ensure that duplicate values receive identical ranking positions without skipping subsequent numbers in the sequence. 
This architectural setup optimizes scalability for any $N$-th highest parameter request and mitigates performance degradation by avoiding a costly, nested subquery or redundant full-table scan.