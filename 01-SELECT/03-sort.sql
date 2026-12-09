-- =====================================
-- 03-sort.sql
-- 第三课: NULL 该排哪，谁说了算
-- =====================================

-- 例子
-- 1. ASC: NULL 排最后
SELECT id, name, dept_id FROM employee ORDER BY dept_id;

-- 2. DESC: NULL 排最前
SELECT id, name, dept_id FROM employee ORDER BY dept_id DESC;

-- 3. 不要依赖默认值,显示写
SELECT id, name, dept_id
FROM employee
ORDER BY dept_id ASC NULLS FIRST;

/*
常见误解：分页为什么会重复 / 漏数据
注意上面 ① 里，张伟和赵敏都是 dept_id = 5，李娜和孙浩都是 6 —— 他们之间的先后，PG 没有义务给你固定顺序
只要排序键不唯一，数据库就有权返回任意顺序，而且它会变：加了索引、更新了数据、换了执行计划、并发写入，顺序都可能不同
*/

-- 危险: 按 status 排序, 7个人并列(status=1),无法保证顺序
SELECT id, name, status
FROM employee
ORDER BY status
LIMIT 3
OFFSET
    0;

SELECT id, name, status
FROM employee
ORDER BY status
LIMIT 3
OFFSET
    3;

-- 正确写法:末尾加唯一键兜底
SELECT id, name, status
FROM employee
ORDER BY status, id
LIMIT 3
OFFSET
    0;

SELECT id, name, status
FROM employee
ORDER BY status, id
LIMIT 3
OFFSET
    3;
