-- 查询：SELECT id, name FROM big_employee WHERE dept_id = ? AND status = 1 ORDER BY hired_at DESC LIMIT 20
-- 怎么建索引？说清列的顺序和每列为什么在那个位置。
-- 提示等值列、排序列、要返回但不用于过滤的列，三类分别怎么处理？
CREATE INDEX idx_emp_dept_status_hired ON big_employee (dept_id, status, hired_at DESC);
-- dept_id, status是等值,放在最前面,hired_at排序,紧跟在等值列后,id是主键,会自动建索引,name只返回,不需要过滤;

