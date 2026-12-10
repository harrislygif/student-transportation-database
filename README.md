# University Student Transportation Database

## Project Overview

The University Student Transportation Database is designed to manage student 
transportation services within a university environment.

The database maintains information about employees, vehicles, students, 
transportation locations, rides, and ride passengers. It supports 
transportation record management, employee assignments, vehicle utilization, 
and student ride history.

## Technologies Used

- SQLite 3.45.1
- SQL
- Ubuntu 24.04
- UTM
- Draw.io
- Git and GitHub
- Markdown

## Database Structure

The database consists of six tables:

- Employee: Stores employee information.
- Vehicle: Stores university transportation vehicle information.
- Student: Stores student information.
- Location: Stores pickup and dropoff locations.
- Ride: Stores transportation records and assignments.
- Ride_Passenger: Resolves the many-to-many relationship between students and rides.

## Entity Relationship Diagrams

### Conceptual ERD

![Conceptual ERD](docs/conceptual_erd.png)

### Logical ERD

![Logical ERD](docs/logical_erd.png)

## Repository Organization

- `docs/` — Project proposal, requirements, business rules, diagrams, logical schema, 
data dictionary, normalization, integrity rules, security, performance, 
and backup documentation.
- `sql/` — Database initialization, table creation, constraints, sample data, 
queries, views, indexes, and security demonstration.
- `backups/` — SQL database backup.

## Database Setup

SQLite must be installed before executing the database scripts.

On Ubuntu, SQLite can be installed using:

```bash
sudo apt install sqlite3
```

From the repository root, create a new database:

```bash
sqlite3 student_transportation.db
```

Execute the following commands inside SQLite in the specified order:

```sql
.read sql/01_create_database.sql
.read sql/02_create_tables.sql
.read sql/04_seed_data.sql
.read sql/06_views.sql
.read sql/07_indexes.sql
```

Table creation and integrity constraints are combined in `02_create_tables.sql`. 
Therefore, a separate `03_constraints.sql` file is not required.

These setup scripts should be executed against a new database to avoid 
duplicate tables and records.

## Sample Data

The database contains 65 fictional records:

| Table | Records |
|---|---:|
| Employee | 5 |
| Vehicle | 5 |
| Student | 15 |
| Location | 5 |
| Ride | 10 |
| Ride_Passenger | 25 |
| Total | 65 |

## Running Queries

Execute the query script inside SQLite:

```sql
.read sql/05_queries.sql
```

The script demonstrates filtering, sorting, joins, aggregate functions, 
grouping, subqueries, NULL handling, and transportation-related business 
queries.

## Security Demonstration

```sql
.read sql/08_security.sql
```

This script demonstrates read-only session behavior.

To restore normal write access:

```sql
PRAGMA query_only = OFF;
```

Additional security information is available in `docs/security.md`.

## Backup and Restore

The database can be restored into a new database using:

```bash
sqlite3 restored_transportation.db < backups/student_transportation_backup.sql
```

Additional backup and restoration instructions are available in
 `docs/backup_restore.md`.

## Implementation Limitations

SQLite was selected due to difficulties configuring MySQL in the development 
environment.

SQLite does not support native database users, roles, GRANT, or REVOKE 
statements. Proposed access roles are documented, and read-only session 
behavior is demonstrated as an alternative.

SQLite's .dump command is used instead of mysqldump.

SQLite does not automatically enforce VARCHAR length limits or DATE formats. 
Minimum passenger participation requires additional validation.

Foreign key enforcement must be enabled for each new database connection.

## Author

Lyla Harris

Trinity Washington University

Fall 2026
