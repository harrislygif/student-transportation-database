Database Normalization

First Normal Form (1NF)

All six tables satisfy First Normal Form because each attribute contains a 
single value, each record is uniquely identifiable, and there are no 
repeating groups.

Multiple students participating in a ride are recorded separately in the 
Ride_Passenger table rather than storing multiple student IDs in a single 
Ride record.

Second Normal Form (2NF)

All six tables satisfy Second Normal Form because they satisfy First Normal 
Form and have no partial dependencies.

Employee, Vehicle, Student, Location, and Ride each have a single-column 
primary key.

Ride_Passenger has a composite primary key consisting of ride_id and 
student_id. Since this table contains no non-key attributes, there are no 
partial dependencies.

Third Normal Form (3NF)

All six tables satisfy Third Normal Form because they satisfy 
Second Normal Form and contain no transitive dependencies under the
 defined business rules.

Employee names, vehicle information, student names, and location names are 
stored in their respective tables rather than being repeated in the Ride table.

The Ride table uses foreign keys to reference the Employee, Vehicle, and
Location tables.

Design Changes and Improvements

The database design separates employees, vehicles, students, locations, and 
rides into individual tables to reduce data redundancy.

The Ride_Passenger table resolves the many-to-many relationship between Ride 
and Student.

Pickup and dropoff locations reference the same Location table, allowing
location information to be maintained without unnecessary duplication.

These design decisions help prevent insertion, update, and deletion anomalies
while maintaining data consistency.
