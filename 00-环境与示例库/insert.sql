-- 对数据表插入对应数据
-- 插入 department 数据
INSERT INTO
    department (name, parent_id)
VALUES ('总部', NULL),
    ('技术部', 1),
    ('销售部', 1),
    ('人事部', 1),
    ('前端组', 2),
    ('后端组', 2)

-- 插入employee数据
INSERT INTO
    employee (
        name,
        email,
        salary,
        hired_at,
        status,
        dept_id,
        profile
    )
VALUES (
        '张伟',
        'zhangwei@demo.com',
        18000.00,
        '2020-03-01',
        1,
        5,
        '{"skills":["Vue","TS"],"level":"P6"}'
    ),
    (
        '李娜',
        'lina@demo.com',
        22000.00,
        '2019-07-15',
        1,
        6,
        '{"skills":["JAVA","Node"],"level":"P5"}'
    ),
    (
        '王强',
        'wangqiang@demo.com',
        15000.00,
        '2021-01-10',
        1,
        3,
        '{"skills":["Vue","SQL"],"level":"P5"}'
    ),
    (
        '刘洋',
        'liuyang@demo.com',
        26000.00,
        '2018-05-20',
        1,
        2,
        '{"skills":["react","node"],"level":"P5"}'
    ),
    (
        '陈静',
        'chenjing@demo.com',
        9000.00,
        '2023-04-01',
        0,
        4,
        '{}'
    ),
    (
        '赵敏',
        'zhaomin@demo.com',
        12000.00,
        '2022-09-01',
        1,
        5,
        '{}'
    ),
    (
        '孙浩',
        'sunhao@demo.com',
        30000.00,
        '2017-11-11',
        1,
        6,
        '{}'
    ),
    (
        '周涛',
        'zhoutao@demo.com',
        7500.00,
        '2024-02-20',
        1,
        NULL,
        '{}'
    );
-- 插入project数据
INSERT INTO
    project (
        name,
        dept_id,
        started_at,
        budget
    )
VALUES (
        'OA 系统重构',
        2,
        '2024-01-01',
        500000.00
    ),
    (
        '商城小程序',
        2,
        '2024-06-01',
        300000.00
    ),
    (
        '客户管理系统',
        3,
        '2025-01-01',
        NULL
    )
    -- 插入project_member数据
INSERT INTO
    project_member (project_id, employee_id, role)
VALUES (1, 1, 'leader'),
    (1, 6, 'member'),
    (1, 2, 'member'),
    (2, 1, 'member'),
    (2, 7, 'leader'),
    (3, 3, 'leader'),
    (3, 7, 'member')
    -- 插入sales_order数据
INSERT INTO
    sales_order (
        employee_id,
        amount,
        status,
        sold_at
    )
VALUES (3, 12000.00, 1, '2024-01-15'),
    (1, 20000.00, 1, '2024-02-10'),
    (3, 8000.00, 1, '2024-02-20'),
    (3, 15000.00, 0, '2024-03-05'),
    (7, 5000.00, 2, '2024-03-12'),
    (3, 22000.00, 1, '2024-03-28'),
    (1, 11000.00, 1, '2024-04-02'),
    (3, 9500.00, 1, '2024-04-18')
