-- Write your query below
Select s.seller_name
From seller s
Where NOT EXISTS (
     Select 1
     From orders o
     Where o.seller_id = s.seller_id AND Extract(Year From sale_date) = '2020'
)
Order by seller_name ASC;