-- =====================================
-- 01-ctid.sql
-- 第一课：索引存的不是数据，是「地址」
-- =====================================

-- 先看看 ctid 长什么样
SELECT ctid, id, name
FROM employee
ORDER BY id;

-- ================================================================
-- 1.造一张 80 万行的临时表

-- ⚠️ 这是临时实验表，不替代你的 employee；用完可以 DROP
DROP TABLE IF EXISTS big_employee;

CREATE TABLE big_employee AS
SELECT g                                     AS id,
       'emp_' || g                           AS name,
       'emp' || g || '@demo.com'             AS email,
       ((random() * 29 + 1)::int) * 1000     AS salary,
       CURRENT_DATE - (random() * 3000)::int AS hired_at,
       1                                     AS status,
       (random() * 5)::int + 1               AS dept_id,
       '{}'::jsonb                           AS profile,
       now()                                 AS created_at
FROM generate_series(1, 800000) AS g;

ANALYZE big_employee;

-- 2.没索引时查一条
EXPLAIN (ANALYZE ,BUFFERS)
SELECT *
FROM big_employee
WHERE email = 'emp500000@demo.com';

-- 3.建索引，再查同一条
CREATE INDEX idx_big_email ON big_employee (email);
ANALYZE big_employee;

EXPLAIN (ANALYZE ,BUFFERS)
SELECT *
FROM big_employee
WHERE email = 'emp500000@demo.com';

-- 4.现在回小表，看那个反直觉的现象
CREATE INDEX idx_employee_email_tmp ON employee (email);
ANALYZE employee;

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM employee
WHERE email = 'zhangwei@demo.com';
