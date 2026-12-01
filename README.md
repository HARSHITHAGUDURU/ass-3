# HCL SQL Assessment 3

**Student name:** [Enter your name]  
**Student ID:** [Enter your student ID]  
**Database:** MySQL [enter version, e.g. 8.0.x]

## Project contents
- `database/01_create_tables.sql` — creates the database and Department, Employee and Project tables.
- `database/02_insert_sample_data.sql` — inserts the supplied sample data.
- `queries/03_crud_queries.sql` — INSERT, UPDATE, DELETE and filtering queries.
- `queries/04_joins_aggregations.sql` — joins, GROUP BY, HAVING and aggregate functions.
- `queries/05_views_indexes_constraints.sql` — view, index and constraint examples.
- `queries/06_transactions.sql` — COMMIT and ROLLBACK examples.
- `ai-validation/07_ai_generated_sql_validation.md` — AI-generated queries, issues and validation notes.
- `screenshots/` — add your own screenshots after running the scripts.

## How to run
1. Open MySQL Workbench or your MySQL command-line client.
2. Run `database/01_create_tables.sql`.
3. Run `database/02_insert_sample_data.sql`.
4. Run the query scripts in numerical order.
5. Check each output and capture screenshots for table creation, query execution, and joins/aggregations.

You can also run from a terminal:
```bash
mysql -u YOUR_USERNAME -p < database/01_create_tables.sql
mysql -u YOUR_USERNAME -p < database/02_insert_sample_data.sql
```
Then run each file in `queries/` in numerical order.

## Important notes
- The schema uses InnoDB so foreign keys and transactions work.
- MySQL does not provide a native `FULL OUTER JOIN`; the script uses `LEFT JOIN UNION RIGHT JOIN`.
- `CHECK` constraints are enforced in MySQL 8.0.16 and later. Confirm your version if a CHECK appears not to be enforced.
- The Employee table allows a NULL Department_ID for the supplied Arjun record.
- `ON DELETE SET NULL` is demonstrated for Employee; `ON DELETE CASCADE` is demonstrated for Project.
- Run the CRUD script as written to insert Anil, update Ravi, and then delete Anil. If you want to retain Anil for later practice, comment out the DELETE statement.

## Evidence to add
Save your own screenshots in `screenshots/`:
- `table_creation.png`
- `query_execution.png`
- `joins_aggregations.png`

## Git submission
Use your assigned personal repository. Follow the instructor's requested folder name if it differs from this folder name. Do not push to the instructor's repository unless instructed.
