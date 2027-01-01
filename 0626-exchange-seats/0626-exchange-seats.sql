SELECT s1.id, s2.student
FROM Seat s1, Seat s2
WHERE s2.id = CASE
    WHEN s1.id % 2 = 0 THEN s1.id - 1
    WHEN s1.id = (SELECT MAX(id) FROM Seat) THEN s1.id
    ELSE s1.id + 1
END
ORDER BY s1.id;