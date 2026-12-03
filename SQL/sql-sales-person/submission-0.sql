Select sp.name
From sales_person sp
Where sp.sales_id NOT IN (
  Select o.sales_id
  From orders o
  Left join company c
   On c.com_id = o.com_id
   Where c.name = 'CRIMSON'
);