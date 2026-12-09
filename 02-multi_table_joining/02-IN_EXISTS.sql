-- =====================================
-- 02-IN_EXISTS.sql
-- 第二课：子查询
-- =====================================

-- ① 同一个需求，三种写法
-- 需求：找出有订单的员工。

-- A. IN
SELECT *
FROM employee
WHERE id IN (SELECT employee_id
             FROM sales_order);

-- B. EXISTS
SELECT *
FROM employee e
WHERE EXISTS (SELECT 1
              FROM sales_order o
              WHERE o.employee_id = e.id);

-- C.JOIN(会重复,必须去重)
SELECT DISTINCT e.*
FROM employee e
         JOIN sales_order o ON o.employee_id = e.id;

-- ================================
-- IN (子查询) 会被改写成连接
EXPLAIN
SELECT *
FROM employee
WHERE id IN (SELECT employee_id
             FROM sales_order);

-- ================================
-- NOT IN 的 NULL 坑

-- 需求:哪些部门一个员工都没有
-- 错误写法
SELECT id, name
FROM department
WHERE id NOT IN (SELECT dept_id
                 FROM employee);

-- 正确写法
SELECT d.id, d.name
FROM department d
WHERE NOT EXISTS (SELECT 1
                  FROM employee e
                  WHERE e.dept_id = d.id);

-- 子查询列不确定 NOT NULL，一律 NOT EXISTS

-- ============================
-- 标量子查询：SELECT 里塞一个小查询
SELECT e.name,
       (SELECT count(*)
        FROM sales_order o
        WHERE o.employee_id = e.id) AS order_cnt
FROM employee e
ORDER BY order_cnt DESC;

-- 标量子查询有个硬约束：只能返回 0 行或 1 行
SELECT e.name,
       (SELECT employee_id
        FROM sales_order)
FROM employee e;
-- ERROR: more than one row returned by a subquery used as an expression

EXPLAIN
SELECT *
FROM employee
WHERE id IN (SELECT employee_id
             FROM sales_order);

