-- 查每个部门的在职人数和平均薪资，按平均薪资从高到低排，
-- 平均薪资保留 2 位小数，没有员工的部门不要出现在结果里。
SELECT dept_id, count(*), round(avg(salary), 2)
FROM employee
WHERE
    status = 1
    AND dept_id IS NOT NULL
GROUP BY
    dept_id;

-- 用 DISTINCT ON 查每个部门入职最晚的在职员工（显示部门名、姓名、入职日期），
-- 没有部门的周涛也要算作独立一组。
SELECT d.name, e.name, e.hired_at
FROM (
        SELECT DISTINCT
            ON (dept_id) dept_id, id, name, hired_at
        FROM employee
        WHERE
            status = 1
        ORDER BY dept_id, hired_at DESC
    ) e
    LEFT JOIN department d ON d.id = e.dept_id
ORDER BY e.dept_id NULLS LAST;
