-- =====================================
-- 04-DELETE_TRUNCATE_COPY.sql
-- 最后一课：DELETE / TRUNCATE / COPY
-- =====================================

-- DELETE 也能 RETURNING
BEGIN;

-- 删掉已经取消的订单(status = 2), 并看看删了什么
DELETE
FROM sales_order
WHERE status = 2
RETURNING *;

ROLLBACK;

-- =====================================
-- DELETE ... USING：PG 的连表删除
BEGIN;

-- 删掉某个员工名下所有的订单
DELETE
FROM sales_order o
    USING employee e
WHERE o.employee_id = e.id
  AND e.name = '王强'
RETURNING o.id,o.amount;

ROLLBACK;

-- =====================================
-- TRUNCATE 在 PG 里能回滚
BEGIN;
TRUNCATE sales_order;
SELECT count(*)
FROM sales_order; -- 0
ROLLBACK;
SELECT count(*)
FROM sales_order;
-- 8 <- 全回来了

-- =====================================
-- COPY：批量导入的正确答案
COPY (SELECT id, name, salary
      FROM employee
      WHERE status = 1)
    TO '/tmp/active.csv' WITH (FORMAT csv , HEADER true);