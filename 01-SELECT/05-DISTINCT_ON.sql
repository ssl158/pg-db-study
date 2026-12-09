-- =====================================
-- 05-DISTINCT_ON.sql
-- 第五课：DISTINCT ON —— 「每组取第一行」
-- =====================================

-- 最小可跑例子
SELECT DISTINCT
    ON (dept_id) dept_id,
    id,
    name,
    salary
FROM employee
WHERE
    status = 1
ORDER BY dept_id, salary DESC, id;

--  唯一的硬规则 DISTINCT ON 必须和 ORDER BY 的开头完全一致
SELECT DISTINCT
    ON (dept_id) dept_id,
    name
FROM employee
ORDER BY salary DESC;
-- Error: SELECT DISTINCT ON expressions must match initial ORDER BY expressions

-- 为什么必须：DISTINCT ON 的语义是「按这些列分组，保留排序后的第一行」。
-- "第一行"完全由 ORDER BY 决定 —— 它得先知道怎么分组，才能知道每组的第一行是谁。
-- 分组列不排在 ORDER BY 最前面，"第一行"就失去意义了。
