Database Integrity Rules

Primary Key Constraints:

-Employee: employee_id

-Vehicle: vehicle_id

-Student: student_id

-Location: location_id

-Ride: ride_id

-Ride_Passenger: composite primary key consisting of ride_id and student_id

Primary keys uniquely identify records. The composite primary key prevents a 
student from being recorded more than once for the same ride.

Foreign Key Constraints:

-Ride.employee_id references Employee.employee_id.

-Ride.vehicle_id references Vehicle.vehicle_id.

-Ride.pickup_location_id references Location.location_id.

-Ride.dropoff_location_id references Location.location_id.

-Ride_Passenger.ride_id references Ride.ride_id.

-Ride_Passenger.student_id references Student.student_id.

Foreign keys ensure that referenced records exist in their respective tables.

NOT NULL Constraints:

All attributes are required and cannot contain NULL values. Each ride must 
have an assigned employee, vehicle, date, pickup location, and dropoff 
location.

UNIQUE Constraints

The vehicle_number attribute must be unique to prevent multiple vehicles 
from having the same assigned vehicle number.

CHECK Constraints

The pickup_location_id and dropoff_location_id must be different to prevent 
a ride from having the same pickup and dropoff location.

DEFAULT Constraints

No default values are assigned because the required information must be 
explicitly provided when creating records.

Referential Integrity

ON DELETE RESTRICT is used for employees, vehicles, locations, and students 
that are referenced by other records. This prevents the accidental removal 
of information associated with transportation records.

ON DELETE CASCADE is used for the relationship between Ride and 
Ride_Passenger. When a ride is deleted, its associated passenger records are 
also deleted.

ON UPDATE CASCADE is used for foreign key relationships to maintain 
consistency if a referenced primary key changes.

Additional Business Rules

Each ride must contain at least one student. This rule requires additional 
application-level validation or database logic because foreign key 
constraints alone do not enforce minimum participation.
