# Airplane Database Management System

This project is a web-based Airport Management System that connects to an SQLite database (`airplane.db`) to manage airports, airlines, flights, passengers, employees, and gates.

## 🚀 Features

- **Real-time Flight Information**: Display departures and arrivals
- **Admin Portal**: Manage airports, airlines, flights, passengers, employees, and gates
- **Database Integration**: Connected to SQLite database with full CRUD operations
- **Responsive Design**: Modern UI with dark/light mode toggle
- **RESTful API**: Backend server with Express.js

## 📋 Prerequisites

- Node.js (v14 or higher)
- npm (Node Package Manager)

## 🔧 Installation

1. **Install Dependencies**
   ```bash
   npm install
   ```

## 🏃‍♂️ Running the Application

1. **Start the Server**
   ```bash
   npm start
   ```
   
   The server will start on `http://localhost:3000`

2. **Access the Application**
   - Open your browser and navigate to: `http://localhost:3000`
   - Or open any of the HTML files directly:
     - `index.html` - Home page
     - `flights.html` - Flight information board
     - `dashboard.html` - Admin dashboard

## 📁 Project Structure

```
Airplane.DB - Copy (3)/
├── server.js           # Express server with API endpoints
├── script.js           # Frontend JavaScript (fetches data from API)
├── style.css           # Styling
├── airplane.db         # SQLite database
├── database.sql        # Database schema
├── package.json        # Node.js dependencies
├── index.html          # Home page
├── flights.html        # Flight board
├── dashboard.html      # Admin portal
├── airports.html       # Airport management
├── airlines.html       # Airline management
├── passengers.html     # Passenger management
├── employees.html      # Employee management
├── gates.html          # Gate management
└── ... (other HTML files)
```

## 🔌 API Endpoints

The backend server provides the following REST API endpoints:

- `GET /api/airports` - Get all airports
- `GET /api/airlines` - Get all airlines
- `GET /api/flights` - Get all flights with airline information
- `GET /api/passengers` - Get all passengers
- `GET /api/employees` - Get all employees
- `GET /api/gates` - Get all gates
- `GET /api/tickets` - Get all tickets with passenger information
- `GET /api/flight-gate-assignments` - Get flight-gate assignments

## 💾 Database Schema

The database includes the following tables:
- **Airport**: Airport information (IATA codes, names, locations)
- **Airline**: Airline details
- **Flight**: Flight information with status and times
- **Passenger**: Passenger records
- **Employee**: Airport employee information
- **Gate**: Gate assignments and status
- **Ticket**: Ticket bookings
- **Flight_Gate_Assignment**: Many-to-many relationship between flights and gates

## 🎨 Features

### Frontend
- Modern, responsive design with glassmorphism effects
- Dark/light mode toggle (persists in localStorage)
- Real-time flight board with departures/arrivals tabs
- Admin portal for data management
- Smooth animations and transitions

### Backend
- RESTful API built with Express.js
- SQLite database integration
- CORS enabled for cross-origin requests
- Error handling and graceful shutdown

## 🔄 Data Flow

1. **Page Load**: When a page loads, `script.js` calls `fetchData()`
2. **API Request**: Fetches data from backend API endpoints
3. **Database Query**: Server queries SQLite database
4. **Response**: Data is returned as JSON
5. **UI Update**: Frontend renders the data in tables/cards
6. **Fallback**: If server is not running, uses mock data

## 🛠️ Development

For development with auto-restart on file changes:

```bash
npm run dev
```

This uses `nodemon` to automatically restart the server when files change.

## ⚠️ Important Notes

- The server must be running for the application to fetch real data from the database
- If the server is not running, the application will fall back to mock data
- Make sure port 3000 is available (or modify the PORT in `server.js`)
- The database file `airplane.db` must be in the same directory as `server.js`

## 🔐 Admin Portal

Access the admin portal at:
- `http://localhost:3000/dashboard.html`

From there you can manage:
- Airports
- Airlines
- Flights
- Passengers
- Employees
- Gates

## 📝 License

This project is for educational purposes.

## 🤝 Contributing

Feel free to fork this project and submit pull requests for any improvements.

---

**Enjoy managing your airport! ✈️**
