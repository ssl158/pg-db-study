# pg-db-study

PostgreSQL 数据库学习仓库

## 简介

本项目用于学习和研究 PostgreSQL 数据库的相关知识，通过大量的 SQL 示例和练习，帮助开发者深入理解 PostgreSQL 的核心特性和高级用法。

## 目录结构

```
pg-db-study/
├── 01-SELECT/                     # SELECT 查询核心知识
│   ├── 01-execution_sequence.sql  # SELECT 语句执行顺序
│   ├── 02-NULL.sql                # NULL 值处理
│   ├── 03-sort.sql                # 排序规则
│   ├── 04-limit.sql               # LIMIT 和分页
│   ├── 05-DISTINCT_ON.sql         # DISTINCT ON 用法
│   └── exercises.sql              # 练习题
│
├── 02-multi_table_joining/        # 多表连接
│   ├── 01-JOIN.sql                # JOIN 连接详解
│   ├── 02-IN_EXISTS.sql           # IN 和 EXISTS 对比
│   └── 03-LATERAL.sql             # LATERAL 语法
│
└── 03-transaction/                # 事务与数据操作
    ├── 01-BEGIN_ROLLBACK.sql      # 事务控制
    ├── 02-ON_CONFLICT.sql         # 冲突处理 (UPSERT)
    ├── 03-UPDATE_FROM.sql         # UPDATE 高级用法
    ├── 04-DELETE_TRUNCATE_COPY.sql # 删除和导入导出
    └── exercises.sql              # 练习题
```

## 学习内容

### 第一章：SELECT 查询核心
- **执行顺序**：深入理解 SQL 查询在 PostgreSQL 中的执行流程
- **NULL 处理**：NULL 值的判断、比较和函数
- **排序规则**：ORDER BY 详解及多列排序
- **分页查询**：LIMIT/OFFSET 使用技巧
- **DISTINCT ON**：高级去重方法

### 第二章：多表连接
- **JOIN 操作**：INNER JOIN、LEFT JOIN、RIGHT JOIN、FULL OUTER JOIN
- **IN vs EXISTS**：不同场景下的性能对比和选择
- **LATERAL 子查询**：跨表关联的强大特性

### 第三章：事务与数据操作
- **事务控制**：BEGIN、COMMIT、ROLLBACK 的使用
- **UPSERT 操作**：ON CONFLICT 实现插入或更新
- **UPDATE 高级用法**：UPDATE FROM 子句
- **数据管理**：DELETE、TRUNCATE、COPY 命令

## 使用方法

1. 确保已安装 PostgreSQL 数据库
2. 使用 psql 或其他数据库客户端连接数据库
3. 执行对应的 SQL 文件学习相关知识点

```bash
# 执行 SELECT 章节示例
psql -U username -d database -f 01-SELECT/01-execution_sequence.sql

# 执行多表连接章节示例
psql -U username -d database -f 02-multi_table_joining/01-JOIN.sql

# 执行事务章节示例
psql -U username -d database -f 03-transaction/01-BEGIN_ROLLBACK.sql
```

## 贡献

欢迎提交 Issue 和 Pull Request 来完善本学习仓库。如果您有更好的示例或发现错误，请随时贡献您的代码。

## 许可证

MIT License