USE AirportDB;
GO


IF OBJECT_ID('Flight_Gate_Assignment', 'U') IS NOT NULL 
    DROP TABLE Flight_Gate_Assignment;

IF OBJECT_ID('Ticket', 'U') IS NOT NULL 
    DROP TABLE Ticket;

IF OBJECT_ID('Employee', 'U') IS NOT NULL 
    DROP TABLE Employee;

IF OBJECT_ID('Flight', 'U') IS NOT NULL 
    DROP TABLE Flight;

IF OBJECT_ID('Gate', 'U') IS NOT NULL 
    DROP TABLE Gate;

IF OBJECT_ID('Passenger_Phone', 'U') IS NOT NULL 
    DROP TABLE Passenger_Phone;

IF OBJECT_ID('Airline_Contact_Info', 'U') IS NOT NULL 
    DROP TABLE Airline_Contact_Info;

IF OBJECT_ID('Passenger', 'U') IS NOT NULL 
    DROP TABLE Passenger;

IF OBJECT_ID('Airline', 'U') IS NOT NULL 
    DROP TABLE Airline;

IF OBJECT_ID('Airport', 'U') IS NOT NULL 
    DROP TABLE Airport;

GO 

-- 1. ≈‰‘«¡ «·Ãœ«Ê· «·ﬁÊÌ… (Strong Entities)

-- 1.1. ÃœÊ· Airport («·„ÿ«—)
-- „·«ÕŸ…:  „ ›ﬂ «·Œ«’Ì… «·„—ﬂ»… Location (Street, Country, City)
CREATE TABLE Airport (
    Airport_ID CHAR(3) PRIMARY KEY, -- «” Œœ«„ ﬂÊœ «·„ÿ«— („À· IATA code) ﬂ„› «Õ √”«”Ì
    [Name] NVARCHAR(100) NOT NULL,
    Street NVARCHAR(100),
    City NVARCHAR(50) NOT NULL,
    Country NVARCHAR(50) NOT NULL,
    CONSTRAINT UQ_AirportName UNIQUE ([Name]) -- «› —«÷ √‰ «”„ «·„ÿ«— ›—Ìœ
);

-- 1.2. ÃœÊ· Airline («·ŒÿÊÿ «·ÃÊÌ…)
CREATE TABLE Airline (
    Airline_ID INT PRIMARY KEY IDENTITY(1,1),
    [Name] NVARCHAR(100) NOT NULL UNIQUE,
    Establishment_Year INT
);

-- 1.3. ÃœÊ· Passenger («·„”«›—)
-- „·«ÕŸ…:  „ ›ﬂ «·Œ«’Ì… «·„—ﬂ»… Name (First, Last)
-- „·«ÕŸ…: Age Derived (ÌıÕ”» „‰  «—ÌŒ «·„Ì·«œ)° ·–« ”‰” Œœ„ Date_of_Birth »œ·« „‰Â
CREATE TABLE Passenger (
    Passenger_ID VARCHAR(20) PRIMARY KEY, -- ﬁœ ÌﬂÊ‰ —ﬁ„ ÃÊ«“ «·”›— √Ê ÂÊÌ… ›—Ìœ…
    First_Name NVARCHAR(50) NOT NULL,
    Last_Name NVARCHAR(50) NOT NULL,
    Address NVARCHAR(200),
    Date_of_Birth DATE,
    -- AGE (Derived) - ·« Ì „  Œ“Ì‰Â ›Ì «·ÃœÊ·° »· ÌıÕ”»
    CONSTRAINT CK_PassengerAge CHECK (DATEDIFF(year, Date_of_Birth, GETDATE()) >= 1)
);

-- 1.4. ÃœÊ· Employee («·„ÊŸ›)
-- „·«ÕŸ…:  „ ›ﬂ «·Œ«’Ì… «·„—ﬂ»… Name (First, Last)
CREATE TABLE Employee (
    Employ_ID INT PRIMARY KEY IDENTITY(1000, 1),
    First_Name NVARCHAR(50) NOT NULL,
    Last_Name NVARCHAR(50) NOT NULL,
    Job_Title NVARCHAR(50),
    Salary DECIMAL(10, 2),
    -- „› «Õ Œ«—ÃÌ ··—»ÿ »‹ Airport (⁄·«ﬁ… Works_At)
    Works_At_Airport_ID CHAR(3) NOT NULL, -- Total Participation „‰ Ã«‰» Employee
    CONSTRAINT PK_Employee_WorksAt FOREIGN KEY (Works_At_Airport_ID)
        REFERENCES Airport(Airport_ID) ON DELETE NO ACTION ON UPDATE CASCADE
);

-- 2. ≈‰‘«¡ Ãœ«Ê· «·Œ’«∆’ «·„ ⁄œœ… «·ﬁÌ„ (Multivalued Attributes)

-- 2.1. ÃœÊ· Contact_Info ··‹ Airline
CREATE TABLE Airline_Contact_Info (
    Airline_ID INT NOT NULL,
    Contact_Value NVARCHAR(100) NOT NULL, -- —ﬁ„ Â« › √Ê »—Ìœ ≈·ﬂ —Ê‰Ì
    PRIMARY KEY (Airline_ID, Contact_Value),
    CONSTRAINT FK_AirlineContact_Airline FOREIGN KEY (Airline_ID)
        REFERENCES Airline(Airline_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 2.2. ÃœÊ· Phone_Number ··‹ Passenger
CREATE TABLE Passenger_Phone (
    Passenger_ID VARCHAR(20) NOT NULL,
    Phone_Number VARCHAR(20) NOT NULL,
    PRIMARY KEY (Passenger_ID, Phone_Number),
    CONSTRAINT FK_PassengerPhone_Passenger FOREIGN KEY (Passenger_ID)
        REFERENCES Passenger(Passenger_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 3. ≈‰‘«¡ ÃœÊ· Flight (Ê ÿ»Ìﬁ «·⁄·«ﬁ«  1:N ›ÌÂ)
CREATE TABLE Flight (
    Flight_Number VARCHAR(10) PRIMARY KEY,
    [Status] NVARCHAR(20),
    Arrival_Time DATETIME NOT NULL,
    -- „›« ÌÕ Œ«—ÃÌ… ··⁄·«ﬁ«  1:N
    
    -- 3.1. ⁄·«ﬁ… Flie_From („€«œ—…/Ê’Ê·):  „  ÿ»ÌﬁÂ« »⁄„ÊœÌ‰ FK (Many-to-One)
    -- «› —«÷Ì«: «·—Õ·… ·Â« „ÿ«— „€«œ—… Ê«Õœ Ê„ÿ«— Ê’Ê· Ê«Õœ
    Departure_Airport_ID CHAR(3) NOT NULL, -- Total Participation (ÌÃ» √‰  €«œ— „‰ „ﬂ«‰)
    Arrival_Airport_ID CHAR(3) NOT NULL,   -- Total Participation (ÌÃ» √‰  ’· ≈·Ï „ﬂ«‰)
    
    -- 3.2. ⁄·«ﬁ… Operate («·ŒÿÊÿ «·ÃÊÌ…): Total Participation „‰ Flight
    Operating_Airline_ID INT NOT NULL,
    
    CONSTRAINT FK_Flight_DepartureAirport FOREIGN KEY (Departure_Airport_ID)
        REFERENCES Airport(Airport_ID),
    CONSTRAINT FK_Flight_ArrivalAirport FOREIGN KEY (Arrival_Airport_ID)
        REFERENCES Airport(Airport_ID),
    CONSTRAINT FK_Flight_Airline FOREIGN KEY (Operating_Airline_ID)
        REFERENCES Airline(Airline_ID)
);

-- 4. ≈‰‘«¡ «·ﬂÌ«‰«  «·÷⁄Ì›… (Weak Entities)

-- 4.1. ÃœÊ· Gate («·»Ê«»…) - ﬂÌ«‰ ÷⁄Ì› »«·‰”»… ·‹ Airport
-- «·„› «Õ «·√”«”Ì: „—ﬂ» (Gate_Number, Locates_Airport_ID)
CREATE TABLE Gate (
    Gate_Number VARCHAR(10) NOT NULL, -- «·„› «Õ «·Ã“∆Ì (Partial Key)
    Terminal NVARCHAR(20),
    [Status] NVARCHAR(20),
    Locates_Airport_ID CHAR(3) NOT NULL, -- «·„› «Õ «·Œ«—ÃÌ ··ﬂÌ«‰ «·ﬁÊÌ (Total Participation)
    PRIMARY KEY (Gate_Number, Locates_Airport_ID),
    CONSTRAINT FK_Gate_Airport FOREIGN KEY (Locates_Airport_ID)
        REFERENCES Airport(Airport_ID) ON DELETE CASCADE ON UPDATE CASCADE -- ON DELETE CASCADE
);

-- 4.2. ÃœÊ· Ticket («· –ﬂ—…) - ”‰⁄ »—Â ﬂÌ«‰ ﬁÊÌ/÷⁄Ì› „—ﬂ»
-- ”‰ﬁÊ„ » „ÀÌ·Â ﬂﬂÌ«‰ ÌÃ„⁄ „›« ÌÕ «·ﬂÌ«‰«  «·√Œ—Ï + „› «ÕÂ «·Ã“∆Ì (Ticket_ID) · ÕœÌœ «·ÂÊÌ….
-- (·Ã⁄·Â« ﬁÊÌ… Ê·ﬂ‰ „⁄ ﬁÌÊœ «·‹ Total Participation «·„ÿ·Ê»…)
CREATE TABLE Ticket (
    Ticket_ID BIGINT PRIMARY KEY IDENTITY(100000, 1), -- „› «Õ ›—Ìœ ·· –ﬂ—…
    Price DECIMAL(10, 2),
    Seat_Number VARCHAR(5),
    Booking_Date DATE NOT NULL,
    
    -- ⁄·«ﬁ… Books (Passenger): Total Participation „‰ Ticket
    Booked_By_Passenger_ID VARCHAR(20) NOT NULL,
    
    -- ⁄·«ﬁ… Include (Flight): Total Participation „‰ Ticket
    For_Flight_Number VARCHAR(10) NOT NULL,
    
    CONSTRAINT FK_Ticket_Passenger FOREIGN KEY (Booked_By_Passenger_ID)
        REFERENCES Passenger(Passenger_ID),
    
    CONSTRAINT FK_Ticket_Flight FOREIGN KEY (For_Flight_Number)
        REFERENCES Flight(Flight_Number)
);

-- 5. ≈‰‘«¡ «·Ãœ«Ê· «·Ê”Ìÿ… ·⁄·«ﬁ«  M:N

-- 5.1. ÃœÊ· Assigned_to (Flight & Gate) - ⁄·«ﬁ… M:N
-- „·«ÕŸ…: «·„‘«—ﬂ… «·ﬂ·Ì… (Total) „‰ Gate  ⁄‰Ì √‰ ﬂ· Gate ÌÃ» √‰  — »ÿ »—Õ·… „«.
-- Ê·ﬂ‰ »„« √‰ Gate ÂÌ ﬂÌ«‰ ÷⁄Ì›° ”ÌﬂÊ‰ „› «ÕÂ« «·„—ﬂ» ÂÊ «·„› «Õ «·Œ«—ÃÌ.
CREATE TABLE Flight_Gate_Assignment (
    Flight_Number VARCHAR(10) NOT NULL,
    Gate_Number VARCHAR(10) NOT NULL,
    Airport_ID CHAR(3) NOT NULL, -- Ã“¡ „‰ „› «Õ Gate «·Œ«—ÃÌ
    Assignment_Date DATE, -- ≈÷«›… Œ«’Ì… ··⁄·«ﬁ…
    PRIMARY KEY (Flight_Number, Gate_Number, Airport_ID),
    
    CONSTRAINT FK_Assignment_Flight FOREIGN KEY (Flight_Number)
        REFERENCES Flight(Flight_Number),
        
    -- «·—»ÿ »«·ﬂÌ«‰ «·÷⁄Ì› Gate ⁄»— „› «ÕÂ «·„—ﬂ»
    CONSTRAINT FK_Assignment_Gate FOREIGN KEY (Gate_Number, Airport_ID)
        REFERENCES Gate(Gate_Number, Locates_Airport_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

---------------------- INSEARTION Data
-- Airport
INSERT INTO Airport (Airport_ID, [Name], Street, City, Country) VALUES
('JFK', N'John F. Kennedy International Airport', N'Queens Blvd', N'New York', N'USA'),
('LAX', N'Los Angeles International Airport', N'Sepulveda Blvd', N'Los Angeles', N'USA'),
('DXB', N'Dubai International Airport', N'Airport Rd', N'Dubai', N'UAE'),
('LHR', N'Heathrow Airport', N'Bath Road', N'London', N'UK'),
('CDG', N'Charles de Gaulle Airport', N'Tremblay-en-France', N'Paris', N'France'),
('PEK', N'Beijing Capital Airport', N'Shunyi District', N'Beijing', N'China'),
('HND', N'Haneda Airport', N'Ota City', N'Tokyo', N'Japan'),
('AMS', N'Amsterdam Schiphol Airport', N'Evert van de Beekstraat', N'Amsterdam', N'Netherlands'),
('FRA', N'Frankfurt Airport', N'Frankfurt', N'Frankfurt', N'Germany'),
('SYD', N'Sydney Airport', N'Mascot', N'Sydney', N'Australia'),
('BKK', N'Suvarnabhumi Airport', N'Racha Thewa', N'Bangkok', N'Thailand'),
('CAI', N'Cairo International Airport', N'El Nozha', N'Cairo', N'Egypt'),
('IST', N'Istanbul Airport', N'Arnavutk?y', N'Istanbul', N'Turkey'),
('MAD', N'Adolfo Su?rez MadridñBarajas Airport', N'Madrid', N'Madrid', N'Spain'),
('DFW', N'Dallas/Fort Worth International Airport', N'DFW Airport', N'Dallas', N'USA'),
('MIA', N'Miami International Airport', N'NW 42nd Ave', N'Miami', N'USA'),
('SFO', N'San Francisco International Airport', N'San Mateo County', N'San Francisco', N'USA'),
('MEX', N'Mexico City International Airport', N'Venustiano Carranza', N'Mexico City', N'Mexico'),
('GRU', N'Guarulhos International Airport', N'Guarulhos', N'Sao Paulo', N'Brazil'),
('EZE', N'Ezeiza International Airport', N'Ezeiza', N'Buenos Aires', N'Argentina'),
('CPT', N'Cape Town International Airport', N'Matroosfontein', N'Cape Town', N'South Africa'),
('HKG', N'Hong Kong International Airport', N'Chek Lap Kok', N'Hong Kong', N'China'),
('DOH', N'Hamad International Airport', N'Doha', N'Doha', N'Qatar'),
('OSL', N'Oslo Airport', N'Ullensaker', N'Oslo', N'Norway'),
('HEL', N'Helsinki Airport', N'Vantaa', N'Helsinki', N'Finland');

-- Airline
SET IDENTITY_INSERT Airline OFF; 
INSERT INTO Airline ([Name], Establishment_Year) VALUES
(N'Emirates', 1985),
(N'Qatar Airways', 1993),
(N'Delta Airlines', 1929),
(N'United Airlines', 1926),
(N'British Airways', 1974),
(N'Air France', 1933),
(N'Lufthansa', 1953),
(N'Turkish Airlines', 1933),
(N'Singapore Airlines', 1972),
(N'Cathay Pacific', 1946),
(N'EgyptAir', 1932),
(N'American Airlines', 1930),
(N'LATAM Airlines', 2012),
(N'KLM Royal Dutch Airlines', 1919),
(N'Qantas', 1920),
(N'Swiss International Air Lines', 2002),
(N'Finnair', 1923),
(N'Aer Lingus', 1936),
(N'Etihad Airways', 2003),
(N'Japan Airlines', 1951);

-- Passenger
INSERT INTO Passenger (Passenger_ID, First_Name, Last_Name, Address, Date_of_Birth) VALUES
('P001', N'√Õ„œ', N'ﬂ„«·', N'12 ‘«—⁄ «·‰Ì·° «·ﬁ«Â—…', '1990-05-15'),
('P002', N'”«—…', N'⁄·Ì', N'45 ÿ—Ìﬁ «·Õ—Ì…° «·≈”ﬂ‰œ—Ì…', '1985-11-20'),
('P003', N'John', N'Smith', N'10 Oak St, New York', '1978-02-10'),
('P004', N'Emily', N'Johnson', N'22 Main Rd, London', '2000-08-01'),
('P005', N'Mohammed', N'Khalifa', N'JBR Tower, Dubai', '1995-03-25'),
('P006', N'Lin', N'Wei', N'34 Li Rd, Beijing', '1980-07-19'),
('P007', N'Sophie', N'Dubois', N'5 Rue Paris', '1999-01-05'),
('P008', N'Ricardo', N'Gomez', N'Ave Sol 101, Madrid', '1970-12-30'),
('P009', N'Fatima', N'Zahra', N'Rabat Center, Rabat', '1992-04-12'),
('P010', N'Chris', N'Evans', N'7 Hollywood Blvd, LA', '1981-09-17'),
('P011', N'Olga', N'Petrov', N'Moscow Lane 5', '1965-06-22'),
('P012', N'Hannah', N'Brown', N'9 Pine Ave, Sydney', '1998-10-14'),
('P013', N'David', N'Lee', N'Seoul Tower Apt', '1994-03-08'),
('P014', N'Laura', N'Garcia', N'Rio Grande 20', '1988-11-03'),
('P015', N'Youssef', N'Hassan', N'Alexandria Street', '1975-01-28'),
('P016', N'Maria', N'Santos', N'Sao Paulo Center', '1991-05-09'),
('P017', N'Alex', N'Wong', N'Kowloon Bay', '1983-04-20'),
('P018', N'Ben', N'Davies', N'Cardiff Wales', '2001-02-18'),
('P019', N'Mia', N'Chen', N'Shanghai Block A', '1996-12-05'),
('P020', N'Ali', N'Sayed', N'Giza Pyramids Rd', '1977-09-29'),
('P021', N'Omar', N'Taha', N'Dubai Marina', '1993-08-11'),
('P022', N'Zoe', N'King', N'London Bridge', '1984-01-07'),
('P023', N'Kevin', N'Perez', N'Miami Beach', '1997-07-07'),
('P024', N'Nadia', N'Fahmy', N'Cairo Heliopolis', '1989-10-02'),
('P025', N'James', N'Bond', N'MI6 HQ', '1972-11-22');

-- Employee 
INSERT INTO Employee (First_Name, Last_Name, Job_Title, Salary, Works_At_Airport_ID) VALUES
(N'Michael', N'Clark', N'Manager', 85000.00, 'JFK'),
(N'Sarah', N'Lee', N'Gate Agent', 45000.00, 'JFK'),
(N'David', N'Wang', N'Security Officer', 55000.00, 'LAX'),
(N'Fatima', N'Al Marzooqi', N'Customer Service', 60000.00, 'DXB'),
(N'Robert', N'Jones', N'Baggage Handler', 35000.00, 'LHR'),
(N'Marie', N'Lefevre', N'Customs Officer', 62000.00, 'CDG'),
(N'Kenji', N'Tanaka', N'Technician', 50000.00, 'HND'),
(N'Lisa', N'M¸ller', N'Operations Coordinator', 75000.00, 'FRA'),
(N'Omar', N'Khaled', N'Duty Manager', 70000.00, 'CAI'),
(N'Aisha', N'Saeed', N'Gate Agent', 44000.00, 'DXB'),
(N'Mark', N'Taylor', N'Security Officer', 53000.00, 'LHR'),
(N'Anna', N'Kaufmann', N'Customer Service', 58000.00, 'AMS'),
(N'Carlos', N'Reyes', N'Manager', 88000.00, 'MAD'),
(N'Susan', N'Chen', N'Gate Agent', 46000.00, 'PEK'),
(N'John', N'Adams', N'Baggage Handler', 36000.00, 'DFW'),
(N'Maria', N'Lopez', N'Operations Coordinator', 73000.00, 'MIA'),
(N'Ali', N'Fahmy', N'Customer Service', 61000.00, 'CAI'),
(N'Jessica', N'Cruz', N'Technician', 51000.00, 'GRU'),
(N'Paul', N'Ryan', N'Security Officer', 54000.00, 'SYD'),
(N'Yara', N'Hasan', N'Duty Manager', 69000.00, 'IST');

-- Airline_Contact_Info
INSERT INTO Airline_Contact_Info (Airline_ID, Contact_Value) VALUES
(1, N'info@emirates.com'), (1, N'+971-4-555-1234'),
(2, N'support@qatar.qa'), (2, N'+974-44-555-555'),
(3, N'delta.care@delta.com'), (3, N'+1-800-221-1212'),
(4, N'contact@united.com'),
(5, N'contact@ba.com'), (5, N'+44-344-493-0787'),
(6, N'service@airfrance.fr'),
(7, N'support@lufthansa.de'), (7, N'+49-69-86-799-799'),
(8, N'info@turkishairlines.com'), (8, N'+90-212-463-6363'),
(9, N'customer@singaporeair.com.sg'),
(10, N'contact@cathaypacific.com'), (10, N'+852-2747-3333'),
(11, N'egyptair@egyptair.com'), (11, N'+20-2-2696-8888'),
(12, N'aa.support@aa.com'),
(13, N'contact@latam.com'),
(14, N'info@klm.com'),
(15, N'contact@qantas.com'), (15, N'+61-2-9691-3696'),
(16, N'info@swiss.com'),
(17, N'support@finnair.com'),
(18, N'info@aerlingus.com'),
(19, N'contact@etihad.ae'),
(20, N'info@jal.co.jp');

-- Passenger_Phone
INSERT INTO Passenger_Phone (Passenger_ID, Phone_Number) VALUES
('P001', '+201012345678'), ('P001', '+201198765432'),
('P002', '+201234567890'),
('P003', '+12125550101'), ('P003', '+12125550102'),
('P004', '+447890123456'),
('P005', '+971501112233'),
('P006', '+861098765432'),
('P007', '+33612345678'),
('P008', '+34600112233'),
('P009', '+212661778899'),
('P010', '+13239876543'),
('P011', '+74950001122'),
('P012', '+61400998877'),
('P013', '+821012345678'),
('P014', '+551199887766'),
('P015', '+201501012020'),
('P016', '+551155554444'),
('P017', '+85290001000'),
('P018', '+442920123456'),
('P019', '+862177778888'),
('P020', '+201020304050'),
('P021', '+97155001122'),
('P022', '+442071112222'),
('P023', '+13056007000'),
('P024', '+201223344556'),
('P025', '+447990001111');

-- Gate
INSERT INTO Gate (Gate_Number, Terminal, [Status], Locates_Airport_ID) VALUES
('A1', N'Terminal 4', N'Available', 'JFK'), ('B2', N'Terminal 4', N'Occupied', 'JFK'),
('C3', N'Terminal 1', N'Available', 'LAX'), ('D4', N'Terminal 2', N'Occupied', 'LAX'),
('E5', N'Terminal 3', N'Available', 'DXB'), ('F6', N'Terminal 3', N'Maintenance', 'DXB'),
('G7', N'Terminal 5', N'Available', 'LHR'), ('H8', N'Terminal 2', N'Occupied', 'LHR'),
('I9', N'Terminal 1', N'Available', 'CDG'), ('J10', N'Terminal 2', N'Occupied', 'CDG'),
('K11', N'Terminal 3', N'Available', 'PEK'), ('L12', N'Terminal 1', N'Occupied', 'HND'),
('M13', N'Terminal 2', N'Available', 'AMS'), ('N14', N'Terminal 1', N'Occupied', 'FRA'),
('O15', N'Terminal 1', N'Available', 'SYD'), ('P16', N'Terminal 2', N'Occupied', 'BKK'),
('Q17', N'Terminal 3', N'Available', 'CAI'), ('R18', N'Terminal 1', N'Occupied', 'IST'),
('S19', N'Terminal 2', N'Available', 'MAD'), ('T20', N'Terminal 4', N'Occupied', 'DFW'),
('U21', N'Terminal 1', N'Available', 'MIA'), ('V22', N'Terminal 2', N'Occupied', 'SFO'),
('W23', N'Terminal 3', N'Available', 'MEX'), ('X24', N'Terminal 1', N'Occupied', 'GRU'),
('Y25', N'Terminal 2', N'Available', 'EZE');

-- Flight
INSERT INTO Flight (Flight_Number, [Status], Arrival_Time, Departure_Airport_ID, Arrival_Airport_ID, Operating_Airline_ID) VALUES
('EK201', N'Scheduled', '2025-12-10 09:00:00', 'DXB', 'JFK', 1),
('QR115', N'Delayed', '2025-12-10 11:30:00', 'DOH', 'LHR', 2),
('DL450', N'On Time', '2025-12-10 14:00:00', 'JFK', 'LAX', 3),
('UA910', N'Scheduled', '2025-12-11 08:00:00', 'LAX', 'SYD', 4),
('BA246', N'On Time', '2025-12-11 10:30:00', 'LHR', 'DXB', 5),
('AF101', N'Scheduled', '2025-12-11 13:00:00', 'CDG', 'MIA', 6),
('LH505', N'Delayed', '2025-12-12 15:00:00', 'FRA', 'CDG', 7),
('TK180', N'On Time', '2025-12-12 17:30:00', 'IST', 'SFO', 8),
('SQ880', N'Scheduled', '2025-12-12 20:00:00', 'SIN', 'HND', 9),
('CX300', N'On Time', '2025-12-13 07:00:00', 'HKG', 'JFK', 10),
('MS800', N'Scheduled', '2025-12-13 09:30:00', 'CAI', 'LHR', 11),
('AA123', N'Delayed', '2025-12-13 12:00:00', 'DFW', 'MAD', 12),
('LA789', N'On Time', '2025-12-14 14:30:00', 'GRU', 'EZE', 13),
('KLM600', N'Scheduled', '2025-12-14 17:00:00', 'AMS', 'CPT', 14),
('QF707', N'On Time', '2025-12-14 19:30:00', 'SYD', 'LAX', 15),
('LX404', N'Scheduled', '2025-12-15 06:00:00', 'ZRH', 'IST', 16),
('AY650', N'Delayed', '2025-12-15 08:30:00', 'HEL', 'CAI', 17),
('EI330', N'On Time', '2025-12-15 11:00:00', 'DUB', 'JFK', 18),
('EY490', N'Scheduled', '2025-12-16 13:30:00', 'AUH', 'DXB', 19),
('JL777', N'On Time', '2025-12-16 16:00:00', 'HND', 'FRA', 20),
('BA200', N'Scheduled', '2025-12-17 18:30:00', 'LHR', 'JFK', 5),
('EK300', N'Delayed', '2025-12-17 21:00:00', 'DXB', 'LHR', 1),
('DL500', N'On Time', '2025-12-18 07:30:00', 'LAX', 'JFK', 3),
('UA650', N'Scheduled', '2025-12-18 10:00:00', 'SFO', 'DXB', 4),
('QR100', N'On Time', '2025-12-18 12:30:00', 'DOH', 'CDG', 2);

-- Ticket
INSERT INTO Ticket (Price, Seat_Number, Booking_Date, Booked_By_Passenger_ID, For_Flight_Number) VALUES
(1200.00, '15A', '2025-11-01', 'P003', 'EK201'),
(850.00, '22C', '2025-11-05', 'P004', 'QR115'),
(350.00, '05B', '2025-11-10', 'P010', 'DL450'),
(1500.00, '30D', '2025-11-15', 'P012', 'UA910'),
(950.00, '10F', '2025-11-20', 'P005', 'BA246'),
(700.00, '18A', '2025-11-25', 'P007', 'AF101'),
(600.00, '08C', '2025-11-28', 'P007', 'LH505'),
(1100.00, '14D', '2025-12-01', 'P009', 'TK180'),
(1350.00, '02A', '2025-12-02', 'P017', 'SQ880'),
(1050.00, '25B', '2025-12-03', 'P003', 'CX300'),
(400.00, '11C', '2025-12-04', 'P001', 'MS800'),
(750.00, '16E', '2025-12-05', 'P014', 'AA123'),
(250.00, '07A', '2025-12-06', 'P016', 'LA789'),
(880.00, '20D', '2025-12-07', 'P022', 'KLM600'),
(450.00, '09F', '2025-12-08', 'P015', 'QF707'),
(650.00, '12A', '2025-12-09', 'P011', 'LX404'),
(300.00, '04B', '2025-12-10', 'P002', 'AY650'),
(1150.00, '17C', '2025-12-11', 'P023', 'EI330'),
(900.00, '01A', '2025-12-12', 'P021', 'EY490'),
(1250.00, '21D', '2025-12-13', 'P013', 'JL777'),
(1000.00, '06B', '2025-12-14', 'P008', 'BA200'),
(1300.00, '19E', '2025-12-15', 'P006', 'EK300'),
(420.00, '03A', '2025-12-16', 'P024', 'DL500'),
(1450.00, '23C', '2025-12-17', 'P019', 'UA650'),
(720.00, '13B', '2025-12-18', 'P025', 'QR100');

-- Flight_Gate_Assignment
INSERT INTO Flight_Gate_Assignment (Flight_Number, Gate_Number, Airport_ID, Assignment_Date) VALUES
('EK201', 'A1', 'JFK', '2025-12-09'),
('QR115', 'G7', 'LHR', '2025-12-09'),
('DL450', 'D4', 'LAX', '2025-12-09'),
('UA910', 'O15', 'SYD', '2025-12-10'),
('BA246', 'E5', 'DXB', '2025-12-10'),
('AF101', 'U21', 'MIA', '2025-12-10'),
('LH505', 'J10', 'CDG', '2025-12-11'),
('TK180', 'V22', 'SFO', '2025-12-11'),
('SQ880', 'L12', 'HND', '2025-12-11'),
('CX300', 'B2', 'JFK', '2025-12-12'),
('MS800', 'Q17', 'CAI', '2025-12-12'),
('AA123', 'S19', 'MAD', '2025-12-12'),
('LA789', 'X24', 'GRU', '2025-12-13'),
('KLM600', 'CPT', 'CPT', '2025-12-13'), 
('QF707', 'C3', 'LAX', '2025-12-14'),
('LX404', 'R18', 'IST', '2025-12-14'),
('AY650', 'Q17', 'CAI', '2025-12-14'),
('EI330', 'A1', 'JFK', '2025-12-15'),
('EY490', 'F6', 'DXB', '2025-12-15'),
('JL777', 'N14', 'FRA', '2025-12-15'),
('BA200', 'B2', 'JFK', '2025-12-16'),
('EK300', 'H8', 'LHR', '2025-12-16'),
('DL500', 'C3', 'LAX', '2025-12-17'),
('UA650', 'E5', 'DXB', '2025-12-17'),
('QR100', 'I9', 'CDG', '2025-12-18');