-- Enable Foreign Key support
PRAGMA foreign_keys = ON;

-- Drop Tables if they exist (Reverse order of dependencies)
DROP TABLE IF EXISTS Flight_Gate_Assignment;
DROP TABLE IF EXISTS Ticket;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Flight;
DROP TABLE IF EXISTS Gate;
DROP TABLE IF EXISTS Passenger_Phone;
DROP TABLE IF EXISTS Airline_Contact_Info;
DROP TABLE IF EXISTS Passenger;
DROP TABLE IF EXISTS Airline;
DROP TABLE IF EXISTS Airport;

-- 1. Airport Table
CREATE TABLE Airport (
    Airport_ID TEXT PRIMARY KEY, -- IATA Code
    Name TEXT NOT NULL UNIQUE,
    Street TEXT,
    City TEXT NOT NULL,
    Country TEXT NOT NULL
);

-- 2. Airline Table
CREATE TABLE Airline (
    Airline_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL UNIQUE,
    Establishment_Year INTEGER
);

-- 3. Passenger Table
CREATE TABLE Passenger (
    Passenger_ID TEXT PRIMARY KEY, -- Passport Number
    First_Name TEXT NOT NULL,
    Last_Name TEXT NOT NULL,
    Address TEXT,
    Date_of_Birth TEXT -- ISO8601 Date String (YYYY-MM-DD)
);

-- 4. Employee Table
CREATE TABLE Employee (
    Employ_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    First_Name TEXT NOT NULL,
    Last_Name TEXT NOT NULL,
    Job_Title TEXT,
    Salary REAL,
    Works_At_Airport_ID TEXT NOT NULL,
    FOREIGN KEY (Works_At_Airport_ID) REFERENCES Airport(Airport_ID) ON DELETE NO ACTION ON UPDATE CASCADE
);

-- 5. Airline Contact Info (Multivalued Attribute)
CREATE TABLE Airline_Contact_Info (
    Airline_ID INTEGER NOT NULL,
    Contact_Value TEXT NOT NULL,
    PRIMARY KEY (Airline_ID, Contact_Value),
    FOREIGN KEY (Airline_ID) REFERENCES Airline(Airline_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 6. Passenger Phone Number (Multivalued Attribute)
CREATE TABLE Passenger_Phone (
    Passenger_ID TEXT NOT NULL,
    Phone_Number TEXT NOT NULL,
    PRIMARY KEY (Passenger_ID, Phone_Number),
    FOREIGN KEY (Passenger_ID) REFERENCES Passenger(Passenger_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 7. Flight Table
CREATE TABLE Flight (
    Flight_Number TEXT PRIMARY KEY,
    Status TEXT,
    Arrival_Time TEXT NOT NULL, -- ISO8601 DateTime
    Departure_Airport_ID TEXT NOT NULL,
    Arrival_Airport_ID TEXT NOT NULL,
    Operating_Airline_ID INTEGER NOT NULL,
    FOREIGN KEY (Departure_Airport_ID) REFERENCES Airport(Airport_ID),
    FOREIGN KEY (Arrival_Airport_ID) REFERENCES Airport(Airport_ID),
    FOREIGN KEY (Operating_Airline_ID) REFERENCES Airline(Airline_ID)
);

-- 8. Gate Table (Weak Entity)
CREATE TABLE Gate (
    Gate_Number TEXT NOT NULL,
    Terminal TEXT,
    Status TEXT,
    Locates_Airport_ID TEXT NOT NULL,
    PRIMARY KEY (Gate_Number, Locates_Airport_ID),
    FOREIGN KEY (Locates_Airport_ID) REFERENCES Airport(Airport_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 9. Ticket Table
CREATE TABLE Ticket (
    Ticket_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Price REAL,
    Seat_Number TEXT,
    Booking_Date TEXT NOT NULL, -- ISO8601 Date
    Booked_By_Passenger_ID TEXT NOT NULL,
    For_Flight_Number TEXT NOT NULL,
    FOREIGN KEY (Booked_By_Passenger_ID) REFERENCES Passenger(Passenger_ID),
    FOREIGN KEY (For_Flight_Number) REFERENCES Flight(Flight_Number)
);

-- 10. Flight Gate Assignment (M:N Relationship)
CREATE TABLE Flight_Gate_Assignment (
    Flight_Number TEXT NOT NULL,
    Gate_Number TEXT NOT NULL,
    Airport_ID TEXT NOT NULL,
    Assignment_Date TEXT,
    PRIMARY KEY (Flight_Number, Gate_Number, Airport_ID),
    FOREIGN KEY (Flight_Number) REFERENCES Flight(Flight_Number),
    FOREIGN KEY (Gate_Number, Airport_ID) REFERENCES Gate(Gate_Number, Locates_Airport_ID) ON DELETE CASCADE ON UPDATE CASCADE
);
