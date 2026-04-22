SELECT 
    s.student_id, 
    s.full_name,
    s.email
FROM 
    Students AS s
WHERE NOT EXISTS (
    SELECT 1 
    FROM Payments AS p 
    WHERE p.student_id = s.student_id 
      AND YEAR(p.payment_date) = 2024
);