-- Active: 1795692705113@@0.0.0.0@5432@demo_pg
-- =====================================
-- 02-NULL.sql
-- 第二课: NULL 不是值，是「不知道」
-- =====================================

-- 数据库的null 不是值,而是[这一格没填],
-- 所以:问「周涛的部门等于 5 吗？」—— 那格是空的，答不上来
--      问「周涛的部门等于 NULL 吗？」—— 还是答不上来（"不知道"等不等于"不知道"，仍然是不知道）

-- SQL的三值逻辑: TRUE / FALSE / UNKNOWN
-- WHERE 只保留 TRUE,UNKNOWN 和 FALSE 会被扔掉

-- 最小执行示例

-- 1. 错误写法
SELECT id, name FROM employee WHERE dept_id = NULL;
-- 永远0行

-- 2. 正确写法
SELECT id, name FROM employee WHERE dept_id IS NULL;

-- 预期 vs 实际：把三值逻辑钉死
SELECT
    NULL = NULL AS eq,
    NULL
    AND TRUE AS and_true,
    NULL
    AND FALSE AS and_false,
    NULL
    OR True AS or_true,
    NULL + 1 AS plus;

-- ====== 坑 A：count(*) ≠ count(col)
SELECT count(*) AS total, count(dept_id) AS with_dept FROM employee;
-- 结果:8 | 7  原因: count(*)数行,count(dept_id)会跳过NULL; sum/avg 也同样跳过NULL (全为 NULL 时返回 NULL, 不是 0)

-- ====== 坑 B: NOT IN 碰到 NULL，整个结果变空集

-- 对照组: 哪些部门没有项目? (预期4行:总部 1 ,人事部: 4 ,前端部 5, 后端 6)
SELECT id, name
FROM department
WHERE
    id NOT IN (
        SELECT dept_id
        FROM project
    );

-- 实验组: 一模一样,只往子查询里注入一个NULL 预期0行
SELECT Id, name
FROM department
WHERE
    id NOT IN (
        SELECT dept_id
        FROM project
        UNION ALL
        SELECT NULL
    );
-- 原因:id NOT IN (2, 2, 3 NULL) 展开成: id<> 2 AND id <> 3 AND id <> NULL;
--      最后一项恒为UNKNOWN,TRUE AND UNKNOWN = UNKNOWN ,而WHERE 只留 TRUE -> 一行不剩

-- 修法1: 把 NULL 挡在子查询里
SELECT id, name
FROM department
WHERE
    id NOT IN (
        SELECT dept_id
        FROM project
        WHERE
            dept_id IS NOT NULL
    );

-- 修法2: NOT EXISTS(推荐,天然 NULL 安全)
SELECT id, name
FROM department d
WHERE
    NOT EXISTS (
        SELECT 1
        FROM project p
        WHERE
            p.dept_id = d.id
    );

-- 两种都该返回 4 行。
/*
NOT EXISTS 为什么天然安全
它不问「等不等于」，只问「存不存在匹配的行」
p.dept_id = d.id 遇到 NULL 时，那一行只是"没匹配上"，不会把整个判断拖成 UNKNOWN。
而 IN / NOT IN 是逐值和列表比大小，一旦列表混进 NULL，逻辑就污染了。
实战结论：子查询列不确定是否 NOT NULL 时，一律用 NOT EXISTS，别用 NOT IN。
*/

-- 坑 C IN ,NULL 只是"不匹配那一项"

SELECT id, name
FROM department
WHERE
    id IN (
        SELECT dept_id
        FROM project
    );
