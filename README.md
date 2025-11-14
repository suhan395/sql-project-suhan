# SQL Project - Sample Relational Database
**Author:** Suhan Mohanty

## Overview
This repository demonstrates hands-on SQL work: schema design, DDL/DML, joins, aggregation, subqueries, views, indexing, and sample stored procedure.  
It is prepared for Cognizant application as proof of hands-on SQL experience.

## Contents
- `schema.sql`        : DDL statements to create tables and constraints.
- `data.sql`          : INSERT statements with sample data.
- `queries.sql`       : Important queries (joins, aggregates, subqueries, window functions).
- `views_and_index.sql`: Views, index examples, and performance notes.
- `stored_procedures.sql`: Example stored procedures (MySQL syntax).
- `ERD.md`            : Simple Entity Relationship Diagram (text).
- `README.md`         : This file.
- `sample_results.txt`: Example output snippets for some queries.

## How to run
You can run this using **SQLite**, **MySQL**, or **PostgreSQL** with slight adjustments.

### Using SQLite (quick demo)
1. Install sqlite3 (if not available).
2. Run:
```bash
sqlite3 sample.db < schema.sql
sqlite3 sample.db < data.sql
sqlite3 sample.db < queries.sql > sample_results.txt
```

### Using MySQL
1. Create a database: `CREATE DATABASE sql_demo; USE sql_demo;`
2. Run the `.sql` files (some syntax in `stored_procedures.sql` uses MySQL features).

## Notes
- `stored_procedures.sql` contains MySQL-style procedures; adapt for PostgreSQL.
- Index creation and performance tips are in `views_and_index.sql`.