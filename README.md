# pg-db-study

PostgreSQL 数据库学习仓库

## 简介

本项目用于学习和研究 PostgreSQL 数据库的相关知识，重点关注 SELECT 语句的执行顺序和内部原理。

## 目录结构

```
01-SELECT/
└── 01-execution_sequence.sql    # SELECT 语句执行顺序
```

## 学习内容

- **SELECT 执行顺序**：深入理解 SQL 查询在 PostgreSQL 中的执行流程

## 使用方法

1. 确保已安装 PostgreSQL 数据库
2. 使用 psql 或其他数据库客户端连接数据库
3. 执行 SQL 文件学习相关知识点

```bash
psql -U username -d database -f 01-SELECT/01-execution_sequence.sql
```

## 贡献

欢迎提交 Issue 和 Pull Request 来完善本学习仓库。

## 许可证

MIT License