# University Student Transportation Database
## Milestone 3: Data Dictionary

### Employee

| Column | Data Type | Key | NULL Allowed | Description |
|---|---|---|---|---|
| employee_id | INT | PK | No | Unique employee identifier |
| first_name | VARCHAR(50) | None | No | Employee first name |
| last_name | VARCHAR(50) | None | No | Employee last name |

### Vehicle

| Column | Data Type | Key | NULL Allowed | Description |
|---|---|---|---|---|
| vehicle_id | INT | PK | No | Unique vehicle identifier |
| vehicle_number | VARCHAR(20) | None | No | Assigned fleet number |
| make | VARCHAR(50) | None | No | Vehicle manufacturer |
| model | VARCHAR(50) | None | No | Vehicle model |

### Student

| Column | Data Type | Key | NULL Allowed | Description |
|---|---|---|---|---|
| student_id | INT | PK | No | Unique student identifier |
| first_name | VARCHAR(50) | None | No | Student first name |
| last_name | VARCHAR(50) | None | No | Student last name |

### Location

| Column | Data Type | Key | NULL Allowed | Description |
|---|---|---|---|---|
| location_id | INT | PK | No | Unique location identifier |
| location_name | VARCHAR(100) | None | No | Name of transportation location |

### Ride

| Column | Data Type | Key | NULL Allowed | Description |
|---|---|---|---|---|
| ride_id | INT | PK | No | Unique ride identifier |
| ride_date | DATE | None | No | Date of transportation service |
| employee_id | INT | FK | No | Assigned employee |
| vehicle_id | INT | FK | No | Assigned vehicle |
| pickup_location_id | INT | FK | No | Pickup location identifier |
| dropoff_location_id | INT | FK | No | Drop-off location identifier |

### Ride_Passenger

| Column | Data Type | Key | NULL Allowed | Description |
|---|---|---|---|---|
| ride_id | INT | PK, FK | No | Associated ride identifier |
| student_id | INT | PK, FK | No | Associated student identifier |

Composite Primary Key: (ride_id, student_id)
