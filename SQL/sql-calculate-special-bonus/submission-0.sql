-- Write your query below
Select employee_id,
  Case 
    When employee_id % 2 != 0 AND name NOT LIKE 'M%' Then salary
    Else 0
  End AS bonus
From employees
Order by employee_id  