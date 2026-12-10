# Database Security

## Database Management System

SQLite is used for the implementation of the University Student 
Transportation Database due to difficulties configuring MySQL in the 
development environment.

Unlike MySQL, SQLite does not provide native database user accounts, roles, 
or GRANT and REVOKE statements.

## Proposed Access Roles

### Transportation Administrator

The Transportation Administrator is responsible for managing transportation 
records.

Proposed permissions:

- SELECT
- INSERT
- UPDATE
- DELETE

### Transportation Viewer

The Transportation Viewer is responsible for retrieving transportation 
information and reviewing reports without modifying records.

Proposed permissions:

- SELECT

## Security Implementation

SQLite's PRAGMA query_only setting was used to demonstrate read-only session 
behavior.

When query_only was enabled, transportation records were successfully 
retrieved through the Ride_Details view.

An attempt to insert an employee record resulted in the following error:

`attempt to write a readonly database (8)`


Normal write access was restored by disabling query_only.

## Security Limitations

The query_only setting demonstrates read-only behavior but does not provide 
authenticated users or enforce role-based access control. A user controlling 
the database connection can disable this setting.

In a production SQLite environment, access should be controlled through 
operating system file permissions and application-level authentication and 
authorization.

## Credential Protection

No database passwords or authentication credentials are stored in the 
GitHub repository.

All sample transportation records contain fictional information.

## Principle of Least Privilege

The proposed access roles follow the principle of least privilege by 
limiting users to the permissions necessary to perform their assigned 
responsibilities.
