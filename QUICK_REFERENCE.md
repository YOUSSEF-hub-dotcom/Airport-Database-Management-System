# Quick Reference Guide

## 🚀 Starting the Application

```bash
# Navigate to project directory
cd "c:\Users\Mahmoud Basem\Desktop\Airplane.DB - Copy (3)"

# Start the server
npm start
```

## 🌐 Access URLs

| Page | URL |
|------|-----|
| Home | http://localhost:3000/index.html |
| Flights | http://localhost:3000/flights.html |
| Dashboard | http://localhost:3000/dashboard.html |
| Airports | http://localhost:3000/airports.html |
| Airlines | http://localhost:3000/airlines.html |
| Passengers | http://localhost:3000/passengers.html |
| Employees | http://localhost:3000/employees.html |
| Gates | http://localhost:3000/gates.html |
| Parking | http://localhost:3000/parking.html |
| Shops | http://localhost:3000/shops.html |
| Services | http://localhost:3000/services.html |
| Contact | http://localhost:3000/contact.html |

## 🔌 API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| /api/airports | GET | Get all airports |
| /api/airlines | GET | Get all airlines |
| /api/flights | GET | Get all flights |
| /api/passengers | GET | Get all passengers |
| /api/employees | GET | Get all employees |
| /api/gates | GET | Get all gates |
| /api/tickets | GET | Get all tickets |
| /api/flight-gate-assignments | GET | Get flight-gate assignments |

## 🛑 Stopping the Server

Press `Ctrl + C` in the terminal where the server is running.

## 🔄 Restarting the Server

```bash
# Stop the server (Ctrl + C)
# Then start again
npm start
```

## 📦 Installing Dependencies (if needed)

```bash
npm install
```

## 🐛 Troubleshooting

### Server won't start
- Check if port 3000 is already in use
- Make sure `airplane.db` exists in the project directory
- Verify Node.js is installed: `node --version`

### No data showing
- Ensure the server is running
- Check browser console for errors (F12)
- Verify database file is not corrupted

### API not responding
- Check server terminal for error messages
- Verify CORS is enabled in `server.js`
- Test API directly: http://localhost:3000/api/airports

## 📝 Project Structure

```
Airplane.DB - Copy (3)/
├── server.js              ← Backend server
├── script.js              ← Frontend logic
├── airplane.db            ← SQLite database
├── package.json           ← Dependencies
├── index.html             ← Home page
├── flights.html           ← Flight board
├── dashboard.html         ← Admin portal
└── ... (other HTML files)
```

## 💡 Tips

1. **Development Mode**: Use `npm run dev` for auto-restart on file changes
2. **Check Logs**: Watch the terminal for server logs and errors
3. **Browser DevTools**: Use F12 to inspect network requests and console logs
4. **Database Viewer**: Use DB Browser for SQLite to view/edit database directly

## 🎯 Common Tasks

### View Database Content
Use DB Browser for SQLite or any SQLite viewer to open `airplane.db`

### Add New Data
Currently, data can be added directly to the database using a SQLite tool

### Modify API Response
Edit the SQL queries in `server.js` to change what data is returned

### Update UI
Modify `script.js` to change how data is displayed

## 📚 Documentation Files

- `README.md` - Full documentation
- `DATABASE_CONNECTION_SUMMARY.md` - Implementation details
- `QUICK_REFERENCE.md` - This file
- `walkthrough.md` - Visual walkthrough with screenshots

---

**Need Help?** Check the README.md for detailed information.
