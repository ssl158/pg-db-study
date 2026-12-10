-- 把 status = 0（离职）的员工删掉，
-- 同时把被删的那些行写进一个新表 employee_archive，
-- 要求这两件事原子完成（要么都成，要么都不成）。

BEGIN;

CREATE TABLE employee_archive AS
SELECT *
FROM employee
WHERE FALSE;

WITH removed AS (
    DELETE FROM employee WHERE status = 0
        RETURNING id, name, email, salary, hired_at)
INSERT
INTO employee_archive (id, name, email, salary, hired_at)
SELECT id, name, email, salary, hired_at
FROM removed;

SELECT id, name, email, salary, hired_at
FROM employee;
SELECT id, name, email, salary, hired_at
FROM employee_archive;

ROLLBACK;

-- 用 ON CONFLICT 实现：往 project_member 插一条成员记录，
-- 如果已经存在，就把 role 改成新值；如果不存在就插入。
-- 要保证 SELECT 能得到最终结果。
BEGIN;

INSERT INTO project_member (project_id, employee_id, role)
VALUES (1, 1, 'reviewer')
ON CONFLICT(project_id, employee_id) DO UPDATE SET role = EXCLUDED.role
RETURNING project_id, employee_id, role;

ROLLBACK;