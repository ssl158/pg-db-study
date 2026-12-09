-- =====================================
-- 01-JOIN.sql
-- 第一课：JOIN 就是「配对游戏」，行数可以算出来
-- =====================================

-- 最小可跑例子
-- 两边配不上的一律扔掉
SELECT count(*)
FROM employee e
         JOIN department d ON e.dept_id = d.id;
-- 左边全留,右边配不上补空
SELECT count(*)
FROM employee e
         LEFT JOIN department d ON e.dept_id = d.id;
-- 右边全留,左边配不上补空
SELECT count(*)
FROM employee e
         RIGHT JOIN department d ON e.dept_id = d.id;
-- 两边全留,缺的补空
SELECT count(*)
FROM employee e
         FULL JOIN department d ON e.dept_id = d.id;
-- 不配对,每张左卡配每张右卡
SELECT count(*)
FROM employee
         CROSS JOIN department;


-- ================================
-- 最大的坑,LEFT JOIN 的条件是写 ON 还是 WHERE

-- 正确写法:条件放 ON: 先按 ON 配对,配不上的左边照样保留
SELECT e.name, d.name
FROM employee e
         LEFT JOIN department d ON e.dept_id = d.id AND d.name = '技术部';

-- 错误写法: 条件放WHERE: LEFT JOIN 直接退化成 INNER JOIN
SELECT e.name, d.name
FROM employee e
         LEFT JOIN department d ON e.dept_id = d.id
WHERE d.name = '技术部'

/*
一句话记法
ON 决定「怎么配」，WHERE 决定「配完留哪些」
ON 里过滤右表 = 「我不想要这个匹配」→ 左边还在。
WHERE 里过滤右表 = 「我不想要这行结果」→ 左边跟着没了。
*/