SELECT id, full_name, email, membership_type, membership_start, membership_end
FROM members
WHERE membership_end >= DATE('now') AND membership_start <= DATE('now')
ORDER BY membership_end;

SELECT v.visit_date, c.name AS class_name, COUNT(*) AS visitors
FROM visits v
JOIN classes c ON c.id = v.class_id
WHERE v.status = 'attended'
GROUP BY v.visit_date, c.id, c.name
ORDER BY v.visit_date DESC, visitors DESC;

SELECT t.full_name AS trainer, t.specialization, GROUP_CONCAT(c.name, ', ') AS classes
FROM trainers t
LEFT JOIN classes c ON c.trainer_id = t.id
GROUP BY t.id, t.full_name, t.specialization
ORDER BY t.full_name;

SELECT m.id, m.full_name, m.email, MAX(v.visit_date) AS last_visit
FROM members m
LEFT JOIN visits v ON v.member_id = m.id
GROUP BY m.id, m.full_name, m.email
HAVING last_visit IS NULL OR last_visit < DATE('now', '-30 days')
ORDER BY last_visit;

SELECT c.name AS class_name, COUNT(*) AS total_visits
FROM visits v
JOIN classes c ON c.id = v.class_id
WHERE v.status = 'attended'
GROUP BY c.id, c.name
ORDER BY total_visits DESC
LIMIT 3;

SELECT membership_type, COUNT(*) AS payments_count, SUM(amount) AS total_revenue
FROM payments
GROUP BY membership_type
ORDER BY total_revenue DESC;

SELECT t.full_name AS trainer,
       c1.name AS class1, s1.day_of_week, s1.start_time AS start1, s1.end_time AS end1,
       c2.name AS class2, s2.start_time AS start2, s2.end_time AS end2
FROM schedule s1
JOIN schedule s2 ON s1.day_of_week = s2.day_of_week
                 AND s1.id < s2.id
                 AND s1.start_time < s2.end_time
                 AND s2.start_time < s1.end_time
JOIN classes c1 ON c1.id = s1.class_id
JOIN classes c2 ON c2.id = s2.class_id
JOIN trainers t ON t.id = c1.trainer_id
WHERE c1.trainer_id = c2.trainer_id
ORDER BY t.full_name;

SELECT DISTINCT m.full_name AS member,
       c1.name AS class1, s1.day_of_week, s1.start_time AS start1, s1.end_time AS end1,
       c2.name AS class2, s2.start_time AS start2, s2.end_time AS end2
FROM schedule s1
JOIN schedule s2 ON s1.day_of_week = s2.day_of_week
                 AND s1.id < s2.id
                 AND s1.start_time < s2.end_time
                 AND s2.start_time < s1.end_time
JOIN classes c1 ON c1.id = s1.class_id
JOIN classes c2 ON c2.id = s2.class_id
JOIN visits v1 ON v1.class_id = c1.id
JOIN visits v2 ON v2.class_id = c2.id AND v2.member_id = v1.member_id
JOIN members m ON m.id = v1.member_id
ORDER BY m.full_name;

SELECT m.id, m.full_name,
       (SELECT COUNT(*) FROM visits v WHERE v.member_id = m.id) AS visits_total,
       (SELECT COALESCE(SUM(p.amount), 0) FROM payments p WHERE p.member_id = m.id) AS total_paid
FROM members m
ORDER BY total_paid DESC, visits_total DESC;

SELECT c.name, c.max_capacity,
       COUNT(DISTINCT v.member_id) AS unique_visitors,
       ROUND(COUNT(DISTINCT v.member_id) * 100.0 / c.max_capacity, 1) AS fill_percent
FROM classes c
LEFT JOIN visits v ON v.class_id = c.id AND v.status = 'attended'
GROUP BY c.id, c.name, c.max_capacity
ORDER BY fill_percent DESC;