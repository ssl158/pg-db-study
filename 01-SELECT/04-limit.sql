-- =====================================
-- 04-limit.sql
-- 第四课：分页 —— 语法、深分页，以及不稳定性
-- =====================================

-- PG数据库分页的正确写法
SELECT id, name FROM employee ORDER BY id LIMIT 3 OFFSET 0;
-- 第一页
SELECT id, name FROM employee ORDER BY id LIMIT 3 OFFSET 3;
-- 第二页

/*
深分页为什么慢
LIMIT 20 OFFSET 1000000 的执行过程是：先产出 1000020 行，再把前 1000000 行扔掉。​
丢弃 ≠ 免费。PG 仍然要为每一行做可见性检查（判断这一版数据你能不能看见），
所以代价随 OFFSET 线性增长。表 8 行时你感觉不到，表 100 万行时第 500 页能卡住几十秒。
*/

-- 游标分页:假设上一页最后一条id = 5
SELECT id, name
FROM employee
WHERE
    id > 5
ORDER BY id
LIMIT 3
    -- id > 5 能直接定位到索引里的位置，不需要"数过前面 5 行"
    -- 代价是不能跳到第 N 页 —— 所以只适合「下一页 / 无限滚动」，不适合「直接跳第 500 页」

-- ============================================================
-- 排序不稳定
-- 用事务包住，跑完 ROLLBACK，数据不留痕

-- 第一步：先记住现在长什么样子，注意 ctid 这一列
SELECT id, name, status, ctid FROM employee ORDER BY status, id;

-- 第二步：开事务，只改李娜一个人的薪资(不看数字，只为触发一次更新)
BEGIN;

UPDATE employee SET salary = salary + 1 WHERE id = 2;

-- 第三步:再看一遍
SELECT id, name, status, ctid FROM employee ORDER BY status, id;

-- 第四步: 撤掉,当没发生过
ROLLBACK;

-- 李娜在结果里位置完全没变（还是第 3 行),
-- 因为你写的是 ORDER BY status, id，id 是唯一的兜底键 —— 顺序由 id 决定，物理位置怎么折腾都不影响
-- ctid变了,其他人没有改变。
-- ctid 是「物理位置」= (页号, 槽位号)
