-- Write your query below
With ranked AS (
     Select student_id , exam_id ,score,
     Row_Number() Over(
        Partition by student_id
        Order by score DESC ,exam_id
     )AS rn
From exam_results
)
Select student_id , exam_id , score
From ranked
Where rn = 1