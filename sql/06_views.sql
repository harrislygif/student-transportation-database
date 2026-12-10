-- University Student Transportation Database
-- Database views

-- View 1: Ride assignments and route details
CREATE VIEW Ride_Details AS
SELECT r.ride_id,
       r.ride_date,
       e.first_name AS employee_first_name,
       e.last_name AS employee_last_name,
       v.vehicle_number,
       p.location_name AS pickup_location,
       d.location_name AS dropoff_location
FROM Ride r
JOIN Employee e
    ON r.employee_id = e.employee_id
JOIN Vehicle v
    ON r.vehicle_id = v.vehicle_id
JOIN Location p
    ON r.pickup_location_id = p.location_id
JOIN Location d
    ON r.dropoff_location_id = d.location_id;

-- View 2: Passenger count for each ride
CREATE VIEW Ride_Passenger_Count AS
SELECT r.ride_id,
       r.ride_date,
       COUNT(rp.student_id) AS passenger_count
FROM Ride r
LEFT JOIN Ride_Passenger rp
    ON r.ride_id = rp.ride_id
GROUP BY r.ride_id, r.ride_date;

