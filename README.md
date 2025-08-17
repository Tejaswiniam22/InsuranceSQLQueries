# Insurance Analytics SQL (MySQL 8+)

This repo helps you import three CSVs (`claims.csv`, `policies.csv`, `customers.csv`) into MySQL and run the analytics queries from your assignment.

## Prerequisites
- MySQL Server 8+ and MySQL Workbench
- CSV files named exactly:
  - `data/customers.csv`
  - `data/policies.csv`
  - `data/claims.csv`

## Quick Start (Workbench)
1. Open `sql/schema.sql` in Workbench and **Run All**.
2. Put your CSVs into the `data/` folder in this project (or note their absolute paths).
3. Open `sql/load.sql`. If you placed CSVs in `data/`, it will work as-is. Otherwise, edit the paths.
4. Run `sql/queries.sql` to see answers.

### If you see `ERROR 3948 (42000): Loading local data is disabled`:
- In Workbench connection settings: **Advanced** → enable **Allow LOAD DATA LOCAL INFILE**.
- Then run: `SET GLOBAL local_infile = 1;` (requires privileges).
- Retry `LOAD DATA LOCAL INFILE ...`.

### If you see `ERROR 1045 (28000): Access denied`:
- Ensure username/password are correct.
- If root password forgot, reset via server admin tools.
- In Workbench, check you're connecting to the right server instance and port.

## GitHub Workflow (terminal)
```bash
# inside the project folder (same level as README.md)
git init
git add .
git commit -m "Insurance analytics SQL solution: schema, loads, queries"
# create a new empty repo on GitHub (via UI)
git remote add origin https://github.com/<your-username>/insurance-analytics-sql.git
git branch -M main
git push -u origin main
```

Or use Workbench's built-in SQL file saving and then commit those files on your machine via Git.

## Files
- `sql/schema.sql` – DDL for tables & indexes.
- `sql/load.sql` – CSV import via `LOAD DATA LOCAL INFILE` (or use Table Data Import Wizard).
- `sql/queries.sql` – All assignment answers in **single statements** (with CTEs/window functions).
- `README.md` – How to run + troubleshooting.

## Notes on Normalization (1NF/2NF/3NF)
- **1NF**: Each table has atomic values, single-valued columns. ✔️ CSVs follow 1NF if rows have one value per field, no lists.
- **2NF**: All non-key columns depend on the whole key. Here, each table has a **single-column primary key** (`CustomerID`, `PolicyNumber`, `ClaimID`), so 2NF holds by design. ✔️
- **3NF**: No transitive dependencies on the primary key.
  - `customers`: `CustomerName`, `Region`, `JoinDate` depend only on `CustomerID`. ✔️
  - `policies`: `CustomerID`, `StartDate`, `EndDate`, `PremiumAmount`, `PolicyType` depend on `PolicyNumber`. ✔️
  - `claims`: `PolicyNumber`, `ClaimAmount`, `ClaimType`, `Timestamp`, `PriorityFlag` depend on `ClaimID`. ✔️
- **Potential issues & fixes**:
  - `Region` being a free-text field can cause inconsistencies (e.g., `south` vs `South`). Use `ENUM` or a reference table `regions(RegionCode, RegionName)`.
  - `PolicyType` and `ClaimType` constrained via `ENUM`; alternatively normalize to reference tables if you expect changes.
  - **Coverage check** uses `EndDate` inclusive. In SQL we model inclusivity as `[StartDate, EndDate + 1 day)` to avoid time boundary bugs.

## Performance
- Indexes added on common predicates/joins:
  - `policies(CustomerID)`, `policies(StartDate, EndDate)`
  - `claims(PolicyNumber)`, `claims(Timestamp)`, `claims(ClaimType)`, `claims(PriorityFlag)`
  - `customers(Region)`
- Queries use CTEs + window functions for clarity and scale.

## How to validate
- After load, run:
```sql
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM policies;
SELECT COUNT(*) FROM claims;
```
- Spot-check a few rows to ensure dates and enums parsed correctly.
