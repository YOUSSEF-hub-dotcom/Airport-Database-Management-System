const express = require('express');
const sqlite3 = require('sqlite3').verbose();
const cors = require('cors');
const path = require('path');

const app = express();
const PORT = 3000;

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.static(__dirname)); // Serve static files from current directory

// Database connection
const db = new sqlite3.Database(path.join(__dirname, 'airplane.db'), (err) => {
    if (err) {
        console.error('Error connecting to database:', err.message);
    } else {
        console.log('Connected to the airplane.db SQLite database.');
    }
});

// API Routes

// Get all airports
app.get('/api/airports', (req, res) => {
    const sql = 'SELECT Airport_ID as id, Name as name, City as city, Country as country FROM Airport';
    db.all(sql, [], (err, rows) => {
        if (err) {
            res.status(500).json({ error: err.message });
            return;
        }
        res.json(rows);
    });
});

// Get all airlines
app.get('/api/airlines', (req, res) => {
    const sql = 'SELECT Airline_ID as id, Name as name, Establishment_Year as est FROM Airline';
    db.all(sql, [], (err, rows) => {
        if (err) {
            res.status(500).json({ error: err.message });
            return;
        }
        res.json(rows);
    });
});

// Get all flights with related data
app.get('/api/flights', (req, res) => {
    const sql = `
        SELECT 
            f.Flight_Number as no,
            f.Status as status,
            f.Arrival_Time as time,
            f.Departure_Airport_ID as from,
            f.Arrival_Airport_ID as to,
            a.Name as airline
        FROM Flight f
        JOIN Airline a ON f.Operating_Airline_ID = a.Airline_ID
    `;
    db.all(sql, [], (err, rows) => {
        if (err) {
            res.status(500).json({ error: err.message });
            return;
        }
        res.json(rows);
    });
});

// Get all passengers
app.get('/api/passengers', (req, res) => {
    const sql = `
        SELECT 
            Passenger_ID as id,
            First_Name as first,
            Last_Name as last,
            Date_of_Birth as dob,
            Address as address
        FROM Passenger
    `;
    db.all(sql, [], (err, rows) => {
        if (err) {
            res.status(500).json({ error: err.message });
            return;
        }
        res.json(rows);
    });
});

// Get all employees
app.get('/api/employees', (req, res) => {
    const sql = `
        SELECT 
            Employ_ID as id,
            First_Name as first,
            Last_Name as last,
            Job_Title as title,
            Salary as salary,
            Works_At_Airport_ID as airport
        FROM Employee
    `;
    db.all(sql, [], (err, rows) => {
        if (err) {
            res.status(500).json({ error: err.message });
            return;
        }
        res.json(rows);
    });
});

// Get all gates
app.get('/api/gates', (req, res) => {
    const sql = `
        SELECT 
            Gate_Number as no,
            Locates_Airport_ID as airport,
            Terminal as terminal,
            Status as status
        FROM Gate
    `;
    db.all(sql, [], (err, rows) => {
        if (err) {
            res.status(500).json({ error: err.message });
            return;
        }
        res.json(rows);
    });
});

// Get all tickets
app.get('/api/tickets', (req, res) => {
    const sql = `
        SELECT 
            t.Ticket_ID as id,
            t.Price as price,
            t.Seat_Number as seat,
            t.Booking_Date as bookingDate,
            p.First_Name || ' ' || p.Last_Name as passengerName,
            t.For_Flight_Number as flightNumber
        FROM Ticket t
        JOIN Passenger p ON t.Booked_By_Passenger_ID = p.Passenger_ID
    `;
    db.all(sql, [], (err, rows) => {
        if (err) {
            res.status(500).json({ error: err.message });
            return;
        }
        res.json(rows);
    });
});

// Get flight gate assignments
app.get('/api/flight-gate-assignments', (req, res) => {
    const sql = `
        SELECT 
            Flight_Number as flightNumber,
            Gate_Number as gateNumber,
            Airport_ID as airportId,
            Assignment_Date as assignmentDate
        FROM Flight_Gate_Assignment
    `;
    db.all(sql, [], (err, rows) => {
        if (err) {
            res.status(500).json({ error: err.message });
            return;
        }
        res.json(rows);
    });
});

// Start server
app.listen(PORT, () => {
    console.log(`Server is running on http://localhost:${PORT}`);
    console.log(`API endpoints available at http://localhost:${PORT}/api/`);
});

// Graceful shutdown
process.on('SIGINT', () => {
    db.close((err) => {
        if (err) {
            console.error(err.message);
        }
        console.log('Database connection closed.');
        process.exit(0);
    });
});
