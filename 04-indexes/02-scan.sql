-- =====================================
-- 02-scan.sql
-- 第二课：三种扫描 —— 分界线是「要回表多少行」
-- 使用01-ctid.sql的80 万行的临时表
-- =====================================

-- 实验：从「极窄」扫到「极宽」，看计划怎么迁移

-- 先补齐两个索引
CREATE INDEX idx_big_dept ON big_employee (dept_id);
CREATE INDEX idx_big_hired ON big_employee (hired_at);

-- 按顺序跑这五条，每条只看第一行的节点名和 Buffers

-- 1.极窄: 约1行(0.0001%)
EXPLAIN (ANALYZE ,BUFFERS)
SELECT *
FROM big_employee
WHERE email = 'emp500000@demo.com';

-- 2.很窄:约 270 行 (0.03%)
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE hired_at = CURRENT_DATE - 1500;

-- 3.中等:约 2.7 万行 (3.3%)
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE hired_at > CURRENT_DATE - 100;

-- 4.较宽:约 13 万行 (16%)
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE dept_id = 3;

-- 5.极宽：约 40 万行（50%）
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE dept_id <= 3;