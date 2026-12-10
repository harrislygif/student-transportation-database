PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE Employee (
    employee_id INT PRIMARY KEY NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);
INSERT INTO Employee VALUES(1,'Jordan','Williams');
INSERT INTO Employee VALUES(2,'Morgan','Davis');
INSERT INTO Employee VALUES(3,'Taylor','Johnson');
INSERT INTO Employee VALUES(4,'Cameron','Brown');
INSERT INTO Employee VALUES(5,'Alex','Wilson');
CREATE TABLE Vehicle (
    vehicle_id INT PRIMARY KEY NOT NULL,
    vehicle_number VARCHAR(20) NOT NULL UNIQUE,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL
);
INSERT INTO Vehicle VALUES(1,'V001','Ford','Transit');
INSERT INTO Vehicle VALUES(2,'V002','Ford','Transit');
INSERT INTO Vehicle VALUES(3,'V003','Toyota','Sienna');
INSERT INTO Vehicle VALUES(4,'V004','Honda','Odyssey');
INSERT INTO Vehicle VALUES(5,'V005','Chrysler','Pacifica');
CREATE TABLE Student (
    student_id INT PRIMARY KEY NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);
INSERT INTO Student VALUES(1,'Avery','Smith');
INSERT INTO Student VALUES(2,'Maya','Jackson');
INSERT INTO Student VALUES(3,'Noah','Thomas');
INSERT INTO Student VALUES(4,'Zoe','White');
INSERT INTO Student VALUES(5,'Elijah','Harris');
INSERT INTO Student VALUES(6,'Amara','Martin');
INSERT INTO Student VALUES(7,'Isaiah','Lewis');
INSERT INTO Student VALUES(8,'Nina','Walker');
INSERT INTO Student VALUES(9,'Miles','Robinson');
INSERT INTO Student VALUES(10,'Jade','Clark');
INSERT INTO Student VALUES(11,'Liam','Hall');
INSERT INTO Student VALUES(12,'Sofia','Young');
INSERT INTO Student VALUES(13,'Micah','Allen');
INSERT INTO Student VALUES(14,'Layla','King');
INSERT INTO Student VALUES(15,'Ethan','Wright');
CREATE TABLE Location (
    location_id INT PRIMARY KEY NOT NULL,
    location_name VARCHAR(100) NOT NULL
);
INSERT INTO Location VALUES(1,'Main Campus');
INSERT INTO Location VALUES(2,'Residence Hall');
INSERT INTO Location VALUES(3,'Metro Station');
INSERT INTO Location VALUES(4,'University Library');
INSERT INTO Location VALUES(5,'Athletic Center');
CREATE TABLE Ride (
    ride_id INT PRIMARY KEY NOT NULL,
    ride_date DATE NOT NULL,
    employee_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    pickup_location_id INT NOT NULL,
    dropoff_location_id INT NOT NULL,

    FOREIGN KEY (employee_id)
        REFERENCES Employee(employee_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,

    FOREIGN KEY (vehicle_id)
        REFERENCES Vehicle(vehicle_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,

    FOREIGN KEY (pickup_location_id)
        REFERENCES Location(location_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,

    FOREIGN KEY (dropoff_location_id)
        REFERENCES Location(location_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,

    CHECK (pickup_location_id <> dropoff_location_id)
);
INSERT INTO Ride VALUES(1,'2026-12-01',1,1,2,1);
INSERT INTO Ride VALUES(2,'2026-12-01',2,2,3,1);
INSERT INTO Ride VALUES(3,'2026-12-02',3,3,1,4);
INSERT INTO Ride VALUES(4,'2026-12-02',4,4,1,5);
INSERT INTO Ride VALUES(5,'2026-12-03',1,1,1,3);
INSERT INTO Ride VALUES(6,'2026-12-03',2,2,2,1);
INSERT INTO Ride VALUES(7,'2026-12-04',3,3,4,2);
INSERT INTO Ride VALUES(8,'2026-12-04',4,4,5,2);
INSERT INTO Ride VALUES(9,'2026-12-05',1,1,3,1);
INSERT INTO Ride VALUES(10,'2026-12-05',2,2,1,2);
CREATE TABLE Ride_Passenger (
    ride_id INT NOT NULL,
    student_id INT NOT NULL,

    PRIMARY KEY (ride_id, student_id),

    FOREIGN KEY (ride_id)
        REFERENCES Ride(ride_id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    FOREIGN KEY (student_id)
        REFERENCES Student(student_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO Ride_Passenger VALUES(1,1);
INSERT INTO Ride_Passenger VALUES(1,2);
INSERT INTO Ride_Passenger VALUES(1,3);
INSERT INTO Ride_Passenger VALUES(2,4);
INSERT INTO Ride_Passenger VALUES(2,5);
INSERT INTO Ride_Passenger VALUES(2,6);
INSERT INTO Ride_Passenger VALUES(3,7);
INSERT INTO Ride_Passenger VALUES(3,8);
INSERT INTO Ride_Passenger VALUES(4,9);
INSERT INTO Ride_Passenger VALUES(4,10);
INSERT INTO Ride_Passenger VALUES(5,1);
INSERT INTO Ride_Passenger VALUES(5,4);
INSERT INTO Ride_Passenger VALUES(5,11);
INSERT INTO Ride_Passenger VALUES(6,2);
INSERT INTO Ride_Passenger VALUES(6,6);
INSERT INTO Ride_Passenger VALUES(6,12);
INSERT INTO Ride_Passenger VALUES(7,7);
INSERT INTO Ride_Passenger VALUES(7,13);
INSERT INTO Ride_Passenger VALUES(8,9);
INSERT INTO Ride_Passenger VALUES(8,14);
INSERT INTO Ride_Passenger VALUES(9,3);
INSERT INTO Ride_Passenger VALUES(9,5);
INSERT INTO Ride_Passenger VALUES(9,11);
INSERT INTO Ride_Passenger VALUES(10,8);
INSERT INTO Ride_Passenger VALUES(10,12);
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
CREATE VIEW Ride_Passenger_Count AS
SELECT r.ride_id,
       r.ride_date,
       COUNT(rp.student_id) AS passenger_count
FROM Ride r
LEFT JOIN Ride_Passenger rp
    ON r.ride_id = rp.ride_id
GROUP BY r.ride_id, r.ride_date;
CREATE INDEX idx_ride_date
ON Ride(ride_date);
CREATE INDEX idx_ride_employee
ON Ride(employee_id);
COMMIT;
