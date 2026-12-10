-- =====================================
-- 01-BEGIN_ROLLBACK.sql
-- 第一课：三种写操作，装在一个能反悔的壳里
-- =====================================

-- 最小可跑例子(一次性跑完)
BEGIN;

-- 1. INSERT: 加个新员工,注意不写 id
INSERT INTO employee (name, email, salary, hired_at, dept_id)
VALUES ('测试甲', 'test1@demo.com', 20000, '2026-01-01', 5)
RETURNING id,name,salary,created_at;

-- 2. UPDATE: 技术部全员涨 10%
UPDATE employee
SET salary = salary * 1.1
WHERE dept_id = 2
RETURNING id,name,salary;

-- 3. DELETE: 把刚加的那个人删掉
DELETE
FROM employee
WHERE email = 'test1@demo.com'
RETURNING id,name,email;

SELECT count(*)
FROM employee;

ROLLBACK;
-- <- 关键：这一步让上面全部报废

-- 结束之后再次查询
SELECT count(*)
FROM employee;

SELECT id, name, salary
FROM employee;

-- ===========================
-- 一个必须注意的细节：id 不会回退
SELECT last_value
FROM pg_sequences
WHERE sequencename = 'employee_id_seq';

-- ===========================
-- 三个误解
/*
「不写 BEGIN 也会生效，那事务是可有可无的」:
    不写 BEGIN 时，每条语句自带一个隐式事务并立即提交（这就是"自动提交"）。
    单条语句确实不用管，但多条要一起成功/一起失败时，必须显式包起来
「ROLLBACK 了为什么 DBeaver 还显示新值」:
    那是客户端的缓存/结果集没刷新，不是数据没回滚。SELECT 一次就对了
「COMMIT 之后还能反悔吗」:
    不能。COMMIT 之后就落盘生效了，撤销只能靠备份或反向操作
*/

-- ===========================
-- 一个零风险的「翻车体验」
-- 这个实验专门踩 PG 特有的事务状态机 —— 报错之后整个事务被锁死
BEGIN;

UPDATE employee
SET salary = 999
WHERE id = 1; -- 这步成功

INSERT INTO employee (name, email, salary, hired_at)
VALUES ('撞车', 'zhangwei@demo.com', 1, CURRENT_DATE); -- 唯一约束冲突，报错

SELECT *
FROM employee; -- <- 看这里，会被拒绝

ROLLBACK;