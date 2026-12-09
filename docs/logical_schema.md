# University Student Transportation Database
## Milestone 3: Logical Database Design
### Relational Schema

#### Employee
Employee(employee_id, first_name, last_name)

Primary Key: employee_id

#### Vehicle
Vehicle(vehicle_id, vehicle_number, make, model)

Primary Key: vehicle_id

#### Student
Student(student_id, first_name, last_name)

Primary Key: student_id

#### Location
Location(location_id, location_name)

Primary Key: location_id

#### Ride
Ride(ride_id, ride_date, employee_id, vehicle_id,
pickup_location_id, dropoff_location_id)

Primary Key: ride_id

Foreign Keys:
- employee_id references Employee(employee_id)
- vehicle_id references Vehicle(vehicle_id)
- pickup_location_id references Location(location_id)
- dropoff_location_id references Location(location_id)

#### Ride_Passenger
Ride_Passenger(ride_id, student_id)

Composite Primary Key: (ride_id, student_id)

Foreign Keys:
- ride_id references Ride(ride_id)
- student_id references Student(student_id)
