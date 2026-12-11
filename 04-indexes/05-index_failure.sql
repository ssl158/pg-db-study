-- =====================================
-- 05-index_failure.sql
-- 第五课：索引失效的八种场景 + 一次设计复盘
-- 使用01-ctid.sql 的 80 万行的临时表
-- =====================================

-- 实验 A：选择性差的三兄弟
-- 1.取反:dept_id 只有1~5, <> 3 覆盖 80% 的行
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE dept_id <> 3;

-- 2.非空: 几乎每一行都满足
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE dept_id IS NOT NULL;

-- 3.对比: 真能过滤的条件
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE dept_id = 3
  AND status = 1;


-- =====================================
-- 实验 B：OR 其实也能走索引
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE dept_id = 1
   OR status = 1;

CREATE INDEX idx_status ON big_employee (status);
ANALYZE big_employee;

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM big_employee
WHERE dept_id = 1
   OR status = 1;

-- =====================================
-- 实验 C：LIKE 前缀

-- 前缀匹配，约 100 行（emp5000xx）
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM big_employee
WHERE email LIKE 'emp5000%';

-- 修法一：换操作符类（索引只服务 LIKE / 范围匹配）
CREATE INDEX idx_email_pattern ON big_employee (email text_pattern_ops);

-- =====================================
-- 实验 D：设计复盘

-- 需求（和笔记练习 3 同一个，但这次要在 80 万行上跑出差别）：
SELECT id, name
FROM big_employee
WHERE dept_id = 3
  AND status = 1
ORDER BY hired_at DESC
LIMIT 20;

-- 第一步：先跑基线，看清它现在有多惨
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, name
FROM big_employee
WHERE dept_id = 3
  AND status = 1
ORDER BY hired_at DESC
LIMIT 20;

-- 第二步：按「三类列」建索引
CREATE INDEX idx_dept_status_hired
    ON big_employee (dept_id, status, hired_at DESC)
    INCLUDE (name);
ANALYZE big_employee;

-- 同一条 SQL 再跑
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, name
FROM big_employee
WHERE dept_id = 3
  AND status = 1
ORDER BY hired_at DESC
LIMIT 20;