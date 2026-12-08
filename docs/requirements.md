# University Student Transportation Database
## Milestone 2: Conceptual Database Design
### Entities and Attributes

#### Entity 1: Employee

Entity Type: Strong Entity

Attributes:
- employee_id (PK)
- first_name
- last_name

Purpose:
Stores information about employees responsible for transporting students.

#### Entity 2: Vehicle

Entity Type: Strong Entity

Attributes:
- vehicle_id (PK)
- vehicle_number
- make
- model

Purpose:
Stores information on all vehicles used to transport students.

#### Entity 3: Student 

Entity Type: Strong Entity

Attributes:
- student_id (PK)
- first_name
- last_name

Purpose:
Stores identifying information about  students that
may request transportation. 

#### Entity 4: Ride 

Entity Type: Strong Entity

Attributes:
- ride_id (PK)
- ride_date
- employee_id (FK)
- vehicle_id (FK)
- pickup_location_id (FK)
- dropoff_location_id (FK)

Purpose:
Records information about each ride, including when it occurred, the
assigned employee, the vehicle used, and the pickup and dropoff 
locations. 

#### Entity 5: Location 

Entity Type: Strong Entity

Attributes:
- location_id (PK)
- location_name

Purpose:
Stores information about locations students may be picked up or
 dropped off. 

#### Entity 6: Ride_Passenger

Entity Type: Associative Entity (Identification Dependent)

Attributes:
- ride_id (PK, FK)
- student_id (PK, FK)
- Composite Primary Key (ride_id, student_id)

Purpose:
Records which students are passengers on each ride, allowing multiple
students to be associated with one ride. 

### System Requirements
1. The database must store information about transportation employees
 and vehicles.
2. The database must record each ride and its assigned employee and
 vehicle.
3. The database must store student passenger information.
4. The database must identify the pickup and drop-off locations of each
 ride.
5. The database must record the date on which each ride occurred.
6. The database must allow multiple students to be associated with the
 same ride.
