-- University Student Transportation Database
-- Table creation and integrity constraints

PRAGMA foreign_keys = ON;

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

CREATE TABLE Vehicle (
    vehicle_id INT PRIMARY KEY NOT NULL,
    vehicle_number VARCHAR(20) NOT NULL UNIQUE,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY NOT NULL,
    location_name VARCHAR(100) NOT NULL
);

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
