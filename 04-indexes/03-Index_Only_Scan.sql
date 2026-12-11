-- =====================================
-- 03-Index_Only_Scan.sql
-- 第三课：Index Only Scan —— 不回表是有前提的
-- 使用01-ctid.sql 的 80 万行的临时表
-- =====================================

-- PG 给每个数据页挂了一个小标记：「这一页里的所有行，对所有事务都可见」（叫 all-visible）。
--
-- 页有 all-visible 标记 → 索引说的就是真的，不用回表
-- 页没这个标记 → 老老实实回表确认

-- 实验：把标签撕掉，看 Heap Fetches 暴涨

-- 1.先确保标签都在
VACUUM big_employee;

-- 2.制造脏页: 更新 16 万行,标签全部失效
UPDATE big_employee
SET salary = salary + 1
WHERE dept_id = 3;

-- 3. 同一条查询.再看
EXPLAIN (ANALYZE ,BUFFERS )
SELECT dept_id
FROM big_employee
WHERE dept_id = 3;

-- 4.重新打标签
VACUUM big_employee;

-- 5. 第三次
EXPLAIN (ANALYZE ,BUFFERS )
SELECT dept_id
FROM big_employee
WHERE dept_id = 3;