-- University Student Transportation Database
-- SQLite security demonstration

-- SQLite does not support database-level users,
-- roles, GRANT or REVOKE statements.

-- Intended roles:
-- Transportation Administrator: SELECT, INSERT,
-- UPDATE and DELETE.
-- Transportation Viewer: SELECT only.

-- Enable foreign key enforcement.
PRAGMA foreign_keys = ON;

-- Demonstrate read-only session behavior.
PRAGMA query_only = ON;

-- Retrieve transportation information.
SELECT * FROM Ride_Details;

-- Verify read-only session setting.
PRAGMA query_only;
