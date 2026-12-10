-- University Student Transportation Database
-- Synthetic sample data

PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

-- Employees
INSERT INTO Employee VALUES
(1, 'Jordan', 'Williams'),
(2, 'Morgan', 'Davis'),
(3, 'Taylor', 'Johnson'),
(4, 'Cameron', 'Brown'),
(5, 'Alex', 'Wilson');

-- Vehicles
INSERT INTO Vehicle VALUES
(1, 'V001', 'Ford', 'Transit'),
(2, 'V002', 'Ford', 'Transit'),
(3, 'V003', 'Toyota', 'Sienna'),
(4, 'V004', 'Honda', 'Odyssey'),
(5, 'V005', 'Chrysler', 'Pacifica');

-- Students
INSERT INTO Student VALUES
(1, 'Avery', 'Smith'),
(2, 'Maya', 'Jackson'),
(3, 'Noah', 'Thomas'),
(4, 'Zoe', 'White'),
(5, 'Elijah', 'Harris'),
(6, 'Amara', 'Martin'),
(7, 'Isaiah', 'Lewis'),
(8, 'Nina', 'Walker'),
(9, 'Miles', 'Robinson'),
(10, 'Jade', 'Clark'),
(11, 'Liam', 'Hall'),
(12, 'Sofia', 'Young'),
(13, 'Micah', 'Allen'),
(14, 'Layla', 'King'),
(15, 'Ethan', 'Wright');

-- Locations
INSERT INTO Location VALUES
(1, 'Main Campus'),
(2, 'Residence Hall'),
(3, 'Metro Station'),
(4, 'University Library'),
(5, 'Athletic Center');

-- Rides
INSERT INTO Ride VALUES
(1, '2026-12-01', 1, 1, 2, 1),
(2, '2026-12-01', 2, 2, 3, 1),
(3, '2026-12-02', 3, 3, 1, 4),
(4, '2026-12-02', 4, 4, 1, 5),
(5, '2026-12-03', 1, 1, 1, 3),
(6, '2026-12-03', 2, 2, 2, 1),
(7, '2026-12-04', 3, 3, 4, 2),
(8, '2026-12-04', 4, 4, 5, 2),
(9, '2026-12-05', 1, 1, 3, 1),
(10, '2026-12-05', 2, 2, 1, 2);

-- Ride passengers
INSERT INTO Ride_Passenger VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 4),
(2, 5),
(2, 6),
(3, 7),
(3, 8),
(4, 9),
(4, 10),
(5, 1),
(5, 4),
(5, 11),
(6, 2),
(6, 6),
(6, 12),
(7, 7),
(7, 13),
(8, 9),
(8, 14),
(9, 3),
(9, 5),
(9, 11),
(10, 8),
(10, 12);

COMMIT;
