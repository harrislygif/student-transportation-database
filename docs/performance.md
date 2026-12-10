# Database Performance

## Index Selection

Two indexes were created to improve the efficiency of frequently used queries in the University Student Transportation Database.

### idx_ride_date

This index is created on the ride_date attribute of the Ride table. It 
supports searches for transportation records on specific dates and assists 
with daily transportation reporting.

### idx_ride_employee

This index is created on the employee_id attribute of the Ride table. It 
supports searches for rides assigned to specific employees and assists with 
employee workload reporting.

## Query Execution Plans

SQLite's EXPLAIN QUERY PLAN command was used to evaluate index utilization.

### Search by Ride Date

```sql
EXPLAIN QUERY PLAN
SELECT * FROM Ride
WHERE ride_date = '2026-12-03';
```

Observed result:

SEARCH Ride USING INDEX idx_ride_date (ride_date=?)

### Search by Employee

```sql
EXPLAIN QUERY PLAN
SELECT * FROM Ride
WHERE employee_id = 1;
```

Observed result:

SEARCH Ride USING INDEX idx_ride_employee (employee_id=?)

## Performance Analysis

Both execution plans confirm that SQLite uses the newly created indexes to 
locate matching records rather than performing full table scans.

These indexes are expected to become increasingly beneficial as the number 
of transportation records grows.

Although indexes require additional storage and maintenance during insert, 
update, and delete operations, they support frequently used searches within 
the transportation database.

The current dataset is relatively small, so no measurable execution time 
improvement is claimed.
