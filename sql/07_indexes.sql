-- University Student Transportation Database
-- Performance indexes

-- Improve searches for rides by date.
CREATE INDEX idx_ride_date
ON Ride(ride_date);

-- Improve searches for rides assigned to employees.
CREATE INDEX idx_ride_employee
ON Ride(employee_id);
