
# Database Backup and Restore

## Backup Method

The University Student Transportation Database uses SQLite's .dump 
command to create a logical database backup.

This method is used as an alternative to MySQL's mysqldump utility 
because the database is implemented using SQLite.

## Backup Procedure

The backup directory was created using:

```bash
mkdir -p backups
```

The database was exported using:

```bash
sqlite3 student_transportation.db .dump > backups/student_transportation_backup.sql
```

The resulting SQL file contains the database structure, records, views, 
indexes, and constraints.

## Restore Procedure

The backup was restored into a separate database using:

```bash
sqlite3 restored_transportation.db < backups/student_transportation_backup.sql
```

A separate database was used to avoid overwriting the original database.

## Restore Verification

The restored database was opened using:

```bash
sqlite3 restored_transportation.db
```

The .tables command confirmed that all six tables and both views were 
successfully restored.

Additional verification commands include:

```sql
SELECT COUNT(*) FROM Ride;
SELECT COUNT(*) FROM Ride_Passenger;

PRAGMA integrity_check;
PRAGMA foreign_key_check;
```

The indexes can be verified using:

```sql
.indexes Ride
```

The expected results include 10 rides, 25 passenger assignments, no integrity 
violations, and both manually created performance indexes.

## Backup Strategy

Regular backups are recommended to prevent data loss and support database 
recovery.

Backups should be stored securely and separately from the original database. 
Restoration should be tested periodically to ensure that backup files 
remain usable.
