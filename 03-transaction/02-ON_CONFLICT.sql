-- =====================================
-- 02-ON_CONFLICT.sql
-- 第二课：ON CONFLICT —— 撞车了不报错，改走另一条路
-- =====================================

-- 两种写法(都在事务里跑，跑完ROLLBACK)
BEGIN;

-- 1.装了就跳过，什么都不做
INSERT INTO employee (name, email, salary, hired_at)
VALUES ('新人甲', 'zhangwei@demo.com', 30000, CURRENT_DATE)
ON CONFLICT (email) DO NOTHING;

-- 2.装了就更新
INSERT INTO employee (name, email, salary, hired_at)
VALUES ('新人乙', 'zhangwei@demo.com', 30000, CURRENT_DATE)
ON CONFLICT (email) DO UPDATE
    SET salary = EXCLUDED.salary,
        name   = EXCLUDED.name
RETURNING id,name,salary, (xmax = 0) AS is_insert;

ROLLBACK;


-- 必踩的坑：冲突目标必须真有唯一约束
INSERT INTO employee (name, email, salary, hired_at)
VALUES ('x', 'x@x.com', 1, CURRENT_DATE)
ON CONFLICT (name) DO NOTHING;
-- 报 there is no unique or exclusion constraint matching the ON CONFLICT specification。
-- PG 不允许你 "随便说一个列当冲突目标" -- 它必须能对应到真实的唯一约束或唯一索引