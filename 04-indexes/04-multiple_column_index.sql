-- =====================================
-- 04-multiple_column_index.sql
-- 第四课：部分索引(partial index),表达式索引,最左前缀 + skip scan
-- 使用01-ctid.sql 的 80 万行的临时表
-- =====================================

-- 前置
-- 把数据改成「少数在职」
UPDATE big_employee
SET status = 0
WHERE id % 20 <> 0;
ANALYZE big_employee;

SELECT status, count(*)
FROM big_employee
GROUP BY status;

-- 预期：1 → 40000、0 → 760000。
-- 这次 UPDATE 又把整张表的 VM 标签全撕了 —— 后面任何 Index Only Scan 都会带 Heap Fetches


-- =====================================

-- 一、部分索引（partial index）：只给 5% 的行建索引

-- 解决什么问题:索引的代价,体积 + 每次写入都要维护

-- 建 + 当场量体积

CREATE INDEX idx_part_email ON big_employee (email) WHERE status = 1;
ANALYZE big_employee;

SELECT indexrelname, pg_size_pretty(pg_relation_size(indexrelid)) AS size, idx_scan
FROM pg_stat_user_indexes
WHERE relname = 'big_employee'
ORDER BY pg_relation_size(indexrelid) DESC;

-- 关键坑,谓词必须被查询[蕴含]
-- 1. 带 status = 1 -> 能用部分索引
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE email = 'emp20@demo.com'
  AND status = 1;

-- 2.不带 status -> 用不上部分索引
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE email = 'emp20@demo.com';

-- 为什么谓词不能用 now()
-- CREATE INDEX ... WHERE created_at > now();   -- ❌ ERROR
-- 不是语法限制，是逻辑上讲不通：
-- 索引一旦建好，内容就固定了；
-- 而 now() 每秒都在变，明天这个索引代表的行集和今天不是一回事。
-- 所以部分索引谓词里只允许常量 + IMMUTABLE 函数。

-- ===================================================
-- 二、表达式索引：WHERE lower(email) = ? 为什么用不上普通索引

-- 解决什么问题:B-tree 排的是列的原值。
-- lower(email) 是个算出来的新值，索引里根本没有它 —— 所以只能全表扫，逐行算 lower() 再比。

-- 1.没表达式索引
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE lower(email) = 'emp500000@demo.com';

-- 2.建表达式索引
CREATE INDEX idx_lower_email ON big_employee (lower(email));
ANALYZE big_employee;

-- 3.同一条查询
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE lower(email) = 'emp500000@demo.com';

-- ===================================================\
-- 三、最左前缀 + skip scan 实测

-- 建索引，然后做三组对照
CREATE INDEX idx_dept_name ON big_employee (dept_id, name);
ANALYZE big_employee;

-- 1.两列都用上
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE dept_id = 3
  AND name = 'emp_500000';

-- 2.只用最左列 (16万行)
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE dept_id = 3;

-- 3.跳过最左列,只查name ---- skip scan 的舞台
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE name = 'emp_500000'

-- 范围条件会截断后面的列
EXPLAIN (ANALYZE ,BUFFERS )
SELECT *
FROM big_employee
WHERE dept_id >= 4
  AND name = 'emp_500000';