-- =====================================
-- 03-UPDATE_FROM.sql
-- 第三课：UPDATE ... FROM —— 连表更新，和它那个不报错的坑
-- =====================================

-- 最小可跑例子
-- 把每个员工的薪资改成他所有订单金额之和
-- FROM 后面是个临时算出来的小表 s（每个员工一行合计），拿它去更新 employee
BEGIN;

UPDATE employee e
SET salary = s.total
FROM (SELECT employee_id, sum(amount) AS total FROM sales_order GROUP BY employee_id) s
WHERE s.employee_id = e.id
RETURNING id,name,salary;

ROLLBACK;


-- 把 GROUP BY 拿掉
BEGIN;

UPDATE employee e
SET salary = o.amount
FROM sales_order o
WHERE o.employee_id = e.id
RETURNING e.id,e.name,e.salary;

ROLLBACK;
-- 不报错，但王强的薪资变成 12000 / 8000 / 15000 / 22000 / 9500 中的某一个 —— 每次可能不一样。