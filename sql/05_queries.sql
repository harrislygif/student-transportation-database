-- University Student Transportation Database
-- Business queries and SQL demonstrations

-- Query 1: Basic SELECT
-- Display all registered students.
SELECT * FROM Student;

-- Query 2: WHERE
-- Identify vehicles manufactured by Ford.
SELECT *
FROM Vehicle
WHERE make = 'Ford';

-- Query 3: ORDER BY
-- Display students alphabetically by last name.
SELECT first_name, last_name
FROM Student
ORDER BY last_name ASC;

-- Query 4: INNER JOIN
-- Identify the employee assigned to each ride.
SELECT r.ride_id, r.ride_date,
       e.first_name, e.last_name
FROM Ride r
JOIN Employee e
    ON r.employee_id = e.employee_id;

-- Query 5: Multi-table JOIN
-- Display ride assignments and transportation routes.
SELECT r.ride_id, r.ride_date,
       e.first_name, e.last_name,
       v.vehicle_number,
       p.location_name AS pickup,
       d.location_name AS dropoff
FROM Ride r
JOIN Employee e
    ON r.employee_id = e.employee_id
JOIN Vehicle v
    ON r.vehicle_id = v.vehicle_id
JOIN Location p
    ON r.pickup_location_id = p.location_id
JOIN Location d
    ON r.dropoff_location_id = d.location_id;

-- Query 6: GROUP BY and COUNT
-- Determine the number of rides assigned to each employee.
SELECT e.employee_id, e.first_name, e.last_name,
       COUNT(r.ride_id) AS total_rides
FROM Employee e
LEFT JOIN Ride r
    ON e.employee_id = r.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name
ORDER BY total_rides DESC;

-- Query 7: HAVING
-- Identify rides carrying at least three students.
SELECT ride_id, COUNT(*) AS passenger_count
FROM Ride_Passenger
GROUP BY ride_id
HAVING COUNT(*) >= 3;

-- Query 8: Subquery
-- Identify students who have participated in rides.
SELECT student_id, first_name, last_name
FROM Student
WHERE student_id IN (
    SELECT student_id
    FROM Ride_Passenger
);

-- Query 9: LEFT JOIN and IS NULL
-- Identify vehicles that have not been used.
SELECT v.vehicle_number, v.make, v.model
FROM Vehicle v
LEFT JOIN Ride r
    ON v.vehicle_id = r.vehicle_id
WHERE r.ride_id IS NULL;

-- Query 10: Aggregate functions
-- Calculate total, minimum, maximum and average
-- passenger counts across all rides.
SELECT SUM(passenger_count) AS total_passengers,
       MIN(passenger_count) AS minimum_passengers,
       MAX(passenger_count) AS maximum_passengers,
       AVG(passenger_count) AS average_passengers
FROM (
    SELECT r.ride_id,
           COUNT(rp.student_id) AS passenger_count
    FROM Ride r
    LEFT JOIN Ride_Passenger rp
        ON r.ride_id = rp.ride_id
    GROUP BY r.ride_id
) AS ride_counts;

-- Query 11: Business question
-- Which pickup locations are used most frequently?
SELECT l.location_name,
       COUNT(r.ride_id) AS total_pickups
FROM Location l
LEFT JOIN Ride r
    ON l.location_id = r.pickup_location_id
GROUP BY l.location_id, l.location_name
ORDER BY total_pickups DESC;

-- Query 12: Student transportation history
-- Display each student's ride history.
SELECT s.first_name, s.last_name,
       r.ride_id, r.ride_date
FROM Student s
JOIN Ride_Passenger rp
    ON s.student_id = rp.student_id
JOIN Ride r
    ON rp.ride_id = r.ride_id
ORDER BY s.last_name, r.ride_date;
