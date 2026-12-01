-- Write your query below
Select c.name 
From Customers AS c 
Left Join orders AS o 
   On c.id = o.customer_id
Where o.id IS NULL
