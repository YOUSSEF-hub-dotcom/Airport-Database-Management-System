-- SQLite version of the comprehensive seed data
-- Converted from SQL Server syntax

PRAGMA foreign_keys = ON;

-- Clear existing data (in reverse order of dependencies)
DELETE FROM Flight_Gate_Assignment;
DELETE FROM Ticket;
DELETE FROM Employee;
DELETE FROM Flight;
DELETE FROM Gate;
DELETE FROM Passenger_Phone;
DELETE FROM Airline_Contact_Info;
DELETE FROM Passenger;
DELETE FROM Airline;
DELETE FROM Airport;

-- Reset AUTOINCREMENT sequences
DELETE FROM sqlite_sequence WHERE name IN ('Airline', 'Employee', 'Ticket');

-- Insert Airports
INSERT INTO Airport (Airport_ID, Name, Street, City, Country) VALUES
('JFK', 'John F. Kennedy International Airport', 'Queens Blvd', 'New York', 'USA'),
('LAX', 'Los Angeles International Airport', 'Sepulveda Blvd', 'Los Angeles', 'USA'),
('DXB', 'Dubai International Airport', 'Airport Rd', 'Dubai', 'UAE'),
('LHR', 'Heathrow Airport', 'Bath Road', 'London', 'UK'),
('CDG', 'Charles de Gaulle Airport', 'Tremblay-en-France', 'Paris', 'France'),
('PEK', 'Beijing Capital Airport', 'Shunyi District', 'Beijing', 'China'),
('HND', 'Haneda Airport', 'Ota City', 'Tokyo', 'Japan'),
('AMS', 'Amsterdam Schiphol Airport', 'Evert van de Beekstraat', 'Amsterdam', 'Netherlands'),
('FRA', 'Frankfurt Airport', 'Frankfurt', 'Frankfurt', 'Germany'),
('SYD', 'Sydney Airport', 'Mascot', 'Sydney', 'Australia'),
('BKK', 'Suvarnabhumi Airport', 'Racha Thewa', 'Bangkok', 'Thailand'),
('CAI', 'Cairo International Airport', 'El Nozha', 'Cairo', 'Egypt'),
('IST', 'Istanbul Airport', 'Arnavutkoy', 'Istanbul', 'Turkey'),
('MAD', 'Adolfo Suarez Madrid-Barajas Airport', 'Madrid', 'Madrid', 'Spain'),
('DFW', 'Dallas/Fort Worth International Airport', 'DFW Airport', 'Dallas', 'USA'),
('MIA', 'Miami International Airport', 'NW 42nd Ave', 'Miami', 'USA'),
('SFO', 'San Francisco International Airport', 'San Mateo County', 'San Francisco', 'USA'),
('MEX', 'Mexico City International Airport', 'Venustiano Carranza', 'Mexico City', 'Mexico'),
('GRU', 'Guarulhos International Airport', 'Guarulhos', 'Sao Paulo', 'Brazil'),
('EZE', 'Ezeiza International Airport', 'Ezeiza', 'Buenos Aires', 'Argentina'),
('CPT', 'Cape Town International Airport', 'Matroosfontein', 'Cape Town', 'South Africa'),
('HKG', 'Hong Kong International Airport', 'Chek Lap Kok', 'Hong Kong', 'China'),
('DOH', 'Hamad International Airport', 'Doha', 'Doha', 'Qatar'),
('OSL', 'Oslo Airport', 'Ullensaker', 'Oslo', 'Norway'),
('HEL', 'Helsinki Airport', 'Vantaa', 'Helsinki', 'Finland'),
('ZRH', 'Zurich Airport', 'Zurich', 'Zurich', 'Switzerland'),
('DUB', 'Dublin Airport', 'Dublin', 'Dublin', 'Ireland'),
('AUH', 'Abu Dhabi International Airport', 'Abu Dhabi', 'Abu Dhabi', 'UAE'),
('SIN', 'Singapore Changi Airport', 'Airport Blvd', 'Singapore', 'Singapore');

-- Insert Airlines
INSERT INTO Airline (Name, Establishment_Year) VALUES
('Emirates', 1985),
('Qatar Airways', 1993),
('Delta Airlines', 1929),
('United Airlines', 1926),
('British Airways', 1974),
('Air France', 1933),
('Lufthansa', 1953),
('Turkish Airlines', 1933),
('Singapore Airlines', 1972),
('Cathay Pacific', 1946),
('EgyptAir', 1932),
('American Airlines', 1930),
('LATAM Airlines', 2012),
('KLM Royal Dutch Airlines', 1919),
('Qantas', 1920),
('Swiss International Air Lines', 2002),
('Finnair', 1923),
('Aer Lingus', 1936),
('Etihad Airways', 2003),
('Japan Airlines', 1951);

-- Insert Passengers
INSERT INTO Passenger (Passenger_ID, First_Name, Last_Name, Address, Date_of_Birth) VALUES
('P001', 'Ahmed', 'Kamal', '12 Nile Street, Cairo', '1990-05-15'),
('P002', 'Sarah', 'Ali', '45 Freedom Road, Alexandria', '1985-11-20'),
('P003', 'John', 'Smith', '10 Oak St, New York', '1978-02-10'),
('P004', 'Emily', 'Johnson', '22 Main Rd, London', '2000-08-01'),
('P005', 'Mohammed', 'Khalifa', 'JBR Tower, Dubai', '1995-03-25'),
('P006', 'Lin', 'Wei', '34 Li Rd, Beijing', '1980-07-19'),
('P007', 'Sophie', 'Dubois', '5 Rue Paris', '1999-01-05'),
('P008', 'Ricardo', 'Gomez', 'Ave Sol 101, Madrid', '1970-12-30'),
('P009', 'Fatima', 'Zahra', 'Rabat Center, Rabat', '1992-04-12'),
('P010', 'Chris', 'Evans', '7 Hollywood Blvd, LA', '1981-09-17'),
('P011', 'Olga', 'Petrov', 'Moscow Lane 5', '1965-06-22'),
('P012', 'Hannah', 'Brown', '9 Pine Ave, Sydney', '1998-10-14'),
('P013', 'David', 'Lee', 'Seoul Tower Apt', '1994-03-08'),
('P014', 'Laura', 'Garcia', 'Rio Grande 20', '1988-11-03'),
('P015', 'Youssef', 'Hassan', 'Alexandria Street', '1975-01-28'),
('P016', 'Maria', 'Santos', 'Sao Paulo Center', '1991-05-09'),
('P017', 'Alex', 'Wong', 'Kowloon Bay', '1983-04-20'),
('P018', 'Ben', 'Davies', 'Cardiff Wales', '2001-02-18'),
('P019', 'Mia', 'Chen', 'Shanghai Block A', '1996-12-05'),
('P020', 'Ali', 'Sayed', 'Giza Pyramids Rd', '1977-09-29'),
('P021', 'Omar', 'Taha', 'Dubai Marina', '1993-08-11'),
('P022', 'Zoe', 'King', 'London Bridge', '1984-01-07'),
('P023', 'Kevin', 'Perez', 'Miami Beach', '1997-07-07'),
('P024', 'Nadia', 'Fahmy', 'Cairo Heliopolis', '1989-10-02'),
('P025', 'James', 'Bond', 'MI6 HQ', '1972-11-22');

-- Insert Employees
INSERT INTO Employee (First_Name, Last_Name, Job_Title, Salary, Works_At_Airport_ID) VALUES
('Michael', 'Clark', 'Manager', 85000.00, 'JFK'),
('Sarah', 'Lee', 'Gate Agent', 45000.00, 'JFK'),
('David', 'Wang', 'Security Officer', 55000.00, 'LAX'),
('Fatima', 'Al Marzooqi', 'Customer Service', 60000.00, 'DXB'),
('Robert', 'Jones', 'Baggage Handler', 35000.00, 'LHR'),
('Marie', 'Lefevre', 'Customs Officer', 62000.00, 'CDG'),
('Kenji', 'Tanaka', 'Technician', 50000.00, 'HND'),
('Lisa', 'Muller', 'Operations Coordinator', 75000.00, 'FRA'),
('Omar', 'Khaled', 'Duty Manager', 70000.00, 'CAI'),
('Aisha', 'Saeed', 'Gate Agent', 44000.00, 'DXB'),
('Mark', 'Taylor', 'Security Officer', 53000.00, 'LHR'),
('Anna', 'Kaufmann', 'Customer Service', 58000.00, 'AMS'),
('Carlos', 'Reyes', 'Manager', 88000.00, 'MAD'),
('Susan', 'Chen', 'Gate Agent', 46000.00, 'PEK'),
('John', 'Adams', 'Baggage Handler', 36000.00, 'DFW'),
('Maria', 'Lopez', 'Operations Coordinator', 73000.00, 'MIA'),
('Ali', 'Fahmy', 'Customer Service', 61000.00, 'CAI'),
('Jessica', 'Cruz', 'Technician', 51000.00, 'GRU'),
('Paul', 'Ryan', 'Security Officer', 54000.00, 'SYD'),
('Yara', 'Hasan', 'Duty Manager', 69000.00, 'IST');

-- Insert Airline Contact Info
INSERT INTO Airline_Contact_Info (Airline_ID, Contact_Value) VALUES
(1, 'info@emirates.com'), (1, '+971-4-555-1234'),
(2, 'support@qatar.qa'), (2, '+974-44-555-555'),
(3, 'delta.care@delta.com'), (3, '+1-800-221-1212'),
(4, 'contact@united.com'),
(5, 'contact@ba.com'), (5, '+44-344-493-0787'),
(6, 'service@airfrance.fr'),
(7, 'support@lufthansa.de'), (7, '+49-69-86-799-799'),
(8, 'info@turkishairlines.com'), (8, '+90-212-463-6363'),
(9, 'customer@singaporeair.com.sg'),
(10, 'contact@cathaypacific.com'), (10, '+852-2747-3333'),
(11, 'egyptair@egyptair.com'), (11, '+20-2-2696-8888'),
(12, 'aa.support@aa.com'),
(13, 'contact@latam.com'),
(14, 'info@klm.com'),
(15, 'contact@qantas.com'), (15, '+61-2-9691-3696'),
(16, 'info@swiss.com'),
(17, 'support@finnair.com'),
(18, 'info@aerlingus.com'),
(19, 'contact@etihad.ae'),
(20, 'info@jal.co.jp');

-- Insert Passenger Phone Numbers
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

-- Insert Gates
INSERT INTO Gate (Gate_Number, Terminal, Status, Locates_Airport_ID) VALUES
('A1', 'Terminal 4', 'Available', 'JFK'), ('B2', 'Terminal 4', 'Occupied', 'JFK'),
('C3', 'Terminal 1', 'Available', 'LAX'), ('D4', 'Terminal 2', 'Occupied', 'LAX'),
('E5', 'Terminal 3', 'Available', 'DXB'), ('F6', 'Terminal 3', 'Maintenance', 'DXB'),
('G7', 'Terminal 5', 'Available', 'LHR'), ('H8', 'Terminal 2', 'Occupied', 'LHR'),
('I9', 'Terminal 1', 'Available', 'CDG'), ('J10', 'Terminal 2', 'Occupied', 'CDG'),
('K11', 'Terminal 3', 'Available', 'PEK'), ('L12', 'Terminal 1', 'Occupied', 'HND'),
('M13', 'Terminal 2', 'Available', 'AMS'), ('N14', 'Terminal 1', 'Occupied', 'FRA'),
('O15', 'Terminal 1', 'Available', 'SYD'), ('P16', 'Terminal 2', 'Occupied', 'BKK'),
('Q17', 'Terminal 3', 'Available', 'CAI'), ('R18', 'Terminal 1', 'Occupied', 'IST'),
('S19', 'Terminal 2', 'Available', 'MAD'), ('T20', 'Terminal 4', 'Occupied', 'DFW'),
('U21', 'Terminal 1', 'Available', 'MIA'), ('V22', 'Terminal 2', 'Occupied', 'SFO'),
('W23', 'Terminal 3', 'Available', 'MEX'), ('X24', 'Terminal 1', 'Occupied', 'GRU'),
('Y25', 'Terminal 2', 'Available', 'EZE'), ('Z26', 'Terminal 1', 'Available', 'CPT');

-- Insert Flights
INSERT INTO Flight (Flight_Number, Status, Arrival_Time, Departure_Airport_ID, Arrival_Airport_ID, Operating_Airline_ID) VALUES
('EK201', 'Scheduled', '2025-12-10 09:00:00', 'DXB', 'JFK', 1),
('QR115', 'Delayed', '2025-12-10 11:30:00', 'DOH', 'LHR', 2),
('DL450', 'On Time', '2025-12-10 14:00:00', 'JFK', 'LAX', 3),
('UA910', 'Scheduled', '2025-12-11 08:00:00', 'LAX', 'SYD', 4),
('BA246', 'On Time', '2025-12-11 10:30:00', 'LHR', 'DXB', 5),
('AF101', 'Scheduled', '2025-12-11 13:00:00', 'CDG', 'MIA', 6),
('LH505', 'Delayed', '2025-12-12 15:00:00', 'FRA', 'CDG', 7),
('TK180', 'On Time', '2025-12-12 17:30:00', 'IST', 'SFO', 8),
('SQ880', 'Scheduled', '2025-12-12 20:00:00', 'SIN', 'HND', 9),
('CX300', 'On Time', '2025-12-13 07:00:00', 'HKG', 'JFK', 10),
('MS800', 'Scheduled', '2025-12-13 09:30:00', 'CAI', 'LHR', 11),
('AA123', 'Delayed', '2025-12-13 12:00:00', 'DFW', 'MAD', 12),
('LA789', 'On Time', '2025-12-14 14:30:00', 'GRU', 'EZE', 13),
('KLM600', 'Scheduled', '2025-12-14 17:00:00', 'AMS', 'CPT', 14),
('QF707', 'On Time', '2025-12-14 19:30:00', 'SYD', 'LAX', 15),
('LX404', 'Scheduled', '2025-12-15 06:00:00', 'ZRH', 'IST', 16),
('AY650', 'Delayed', '2025-12-15 08:30:00', 'HEL', 'CAI', 17),
('EI330', 'On Time', '2025-12-15 11:00:00', 'DUB', 'JFK', 18),
('EY490', 'Scheduled', '2025-12-16 13:30:00', 'AUH', 'DXB', 19),
('JL777', 'On Time', '2025-12-16 16:00:00', 'HND', 'FRA', 20),
('BA200', 'Scheduled', '2025-12-17 18:30:00', 'LHR', 'JFK', 5),
('EK300', 'Delayed', '2025-12-17 21:00:00', 'DXB', 'LHR', 1),
('DL500', 'On Time', '2025-12-18 07:30:00', 'LAX', 'JFK', 3),
('UA650', 'Scheduled', '2025-12-18 10:00:00', 'SFO', 'DXB', 4),
('QR100', 'On Time', '2025-12-18 12:30:00', 'DOH', 'CDG', 2);

-- Insert Tickets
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

-- Insert Flight Gate Assignments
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
('KLM600', 'Z26', 'CPT', '2025-12-13'),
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

-- Verification
SELECT 'Airports: ' || COUNT(*) FROM Airport;
SELECT 'Airlines: ' || COUNT(*) FROM Airline;
SELECT 'Flights: ' || COUNT(*) FROM Flight;
SELECT 'Passengers: ' || COUNT(*) FROM Passenger;
SELECT 'Employees: ' || COUNT(*) FROM Employee;
SELECT 'Gates: ' || COUNT(*) FROM Gate;
SELECT 'Tickets: ' || COUNT(*) FROM Ticket;
SELECT 'Flight Gate Assignments: ' || COUNT(*) FROM Flight_Gate_Assignment;
