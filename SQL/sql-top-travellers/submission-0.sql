-- Write your query below
Select u.name,
 Coalesce(SUM(r.distance), 0 ) AS travelled_distance
From users u
Left Join rides r
  On u.id = r.user_id
Group By u.id
Order by travelled_distance DESC , u.name ASC;