-- ====================================
-- 01-execution_sequence.sql
-- 第一课:写的顺序不等于执行的顺序
-- ====================================

-- 书写：  SELECT → FROM  → WHERE    → GROUP BY → HAVING → ORDER BY → LIMIT
-- 执行：  FROM   → WHERE → GROUP BY → HAVING   → SELECT → ORDER BY → LIMIT

-- 最小可执行例子
-- 1. 错误写法:
SELECT salary * 12 AS annual FROM employee WHERE annual > 200000;
-- 输出:Error: column "annual" does not exist, 原因:WHERE 先执行，annual 这个别名还没被创造出来

-- 2. 写法1: 把表达式再抄一遍
SELECT salary * 12 AS annial
FROM employee
WHERE
    salary * 12 > 200000;
-- 输出4行数据 原因:表达式重算一遍就能比较

-- 3. 写法2: 套一层子查询,让别名先[存在]
SELECT *
FROM (
        SELECT salary * 12 AS annual
        FROM employee
    ) t
WHERE
    t.annual > 200000;
-- 输出4行数据 原因:子查询先产出带 annual 列的结果集，外层 WHERE 才看得到

-- 4. 但是 ORDER BY 里可以用别名
SELECT salary * 12 AS annual FROM employee ORDER BY annual DESC;
-- 输出8行数据 原因:ORDER BY 在 SELECT 之后，别名已经存在
