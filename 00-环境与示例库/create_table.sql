-- 本套学习所需的数据表
-- 建department表
CREATE TABLE department (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    parent_id INTEGER REFERENCES department (id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
)

-- 建employee表
CREATE TABLE employee (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    salary numeric(10, 2) NOT NULL CHECK (salary >= 0),
    hired_at date NOT NULL,
    status SMALLINT NOT NULL DEFAULT 1, -- 1 在职 0 离职
    dept_id INTEGER REFERENCES department (id),
    profile JSONB NOT NULL DEFAULT '{}'::JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 建project表
CREATE TABLE project (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    dept_id INTEGER REFERENCES department (id),
    started_at DATE NOT NULL,
    budget NUMERIC(12, 2)
)

-- 建project_member表
CREATE TABLE project_member (
    project_id INTEGER NOT NULL REFERENCES project (id) ON DELETE CASCADE,
    employee_id INTEGER NOT NULL REFERENCES employee (id) ON DELETE CASCADE,
    role TEXT NOT NULL DEFAULT 'member',
    joined_at timestamptz NOT NULL DEFAULT NOW(),
    PRIMARY KEY (project_id, employee_id)
)

-- 建sales_order表
CREATE TABLE sales_order (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee (id),
    amount NUMERIC(12, 2) NOT NULL CHECK (amount > 0),
    status SMALLINT NOT NULL DEFAULT 0, -- O 待付 1 已付 2 已取消
    sold_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
)
