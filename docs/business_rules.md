# University Student Transportation Database
## Milestone 2: Business Rules

### 1. Employee and Ride 

- An emmployee may be assigned zero or many rides. 
- Each ride must be assigned to exactly one employee.

Relationship Degree: Binary
Cardinality: One to Many (1:M)

Participation:
- Employee: Partial
- Ride Total

### 2. Vehicle and Ride

- A vehicle may be used fot zero or many rides. 
-  Each ride must use exactly one vehicle. 

Relationship Degree: Binary
Cardinality: One to Many (1:M)

Participation: 
- Vehicle: Partial
- Ride: Total 

### 3. Location and Ride (Pickup)

- A location may be used as a pickup location for zero or many rides.
- Each ride must have exactly one pickup location.

Relationship Degree: Binary
Cardinality: One to Many (1:M)

Participation:
- Location: Partial
- Ride: Total

### 4.  Location and Ride (Drop-off)

- A location may be used as a drop-off location fro zero or many rides.
- Each ride must have exactly one drop-off location.

Relationship Degree: Binary
Cardinality: One to Many (1:M)

Participation:
- Location: Partial
- Ride: Total

### 5. Ride and Ride_Passenger

- Each ride must have one or more passenger records.
- Each passenger record must be associated with exactly one ride.

Relationship Degree: Binary
Cardinality: One to Many (1:M)

Participation:
-Ride: Total
-Ride_Passenger: Total

### 6. Student and Ride_Passenger

- A student may be associated with zero or many passenger records. 
- Each passenger record must be associated with exactly one student.

Relationship Degree: Binary
Cardinality: One to Many (1:M)

Participation:
- Student: Partial 
- Ride_Passenger: Total

### Additional Business Rules

- Each Ride must have a recorded date.
- A student cannot be recorded as a passenger on the same ride more than once/
- The many to many relationship between Student and Ride is resolved through Ride_Passenger. 
