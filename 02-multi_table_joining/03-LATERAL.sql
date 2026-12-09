-- =====================================
-- 03-LATERAL.sql
-- 第三课：LATERAL
-- =====================================

-- A.子查询写在 SELECT 里,能引用 e.id
SELECT e.name, (SELECT count(*) FROM sales_order o WHERE o.employee_id = e.id) AS cnt
FROM employee e;

-- B.同一个子查询挪到 FROM 里,直接编译不过
SELECT e.name, x.cnt
FROM employee e,
     (SELECT count(*) AS cnt FROM sales_order o WHERE o.employee_id = e.id) x;


-- 加上 LATERAL 就能跑了
SELECT e.name, x.cnt
FROM employee e
         CROSS JOIN LATERAL (SELECT count(*) AS cnt FROM sales_order o WHERE o.employee_id = e.id) x;
-- 能用标量子查询的地方就别上 LATERAL，简单优先

-- 真正非它不可的场景
-- 每个员工「最近一笔订单」
SELECT e.name, o.amount, o.sold_at
FROM employee e
         LEFT JOIN LATERAL (
    SELECT amount, sold_at
    FROM sales_order o
    WHERE o.employee_id = e.id
    ORDER BY o.sold_at DESC, o.id DESC
    LIMIT 1) o ON true;

-- LEFT 改成 CROSS
SELECT e.name, o.amount, o.sold_at
FROM employee e
         CROSS JOIN LATERAL (
    SELECT amount, sold_at
    FROM sales_order o
    WHERE o.employee_id = e.id
    ORDER BY o.sold_at DESC, o.id DESC
    LIMIT 1) o;