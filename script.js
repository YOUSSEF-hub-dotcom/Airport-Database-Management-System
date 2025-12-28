document.addEventListener('DOMContentLoaded', () => {
    // --- API CONFIGURATION ---
    const API_BASE_URL = 'http://localhost:3000/api';

    // Data storage
    let airports = [];
    let airlines = [];
    let flights = [];
    let passengers = [];
    let employees = [];
    let gates = [];

    // Fetch data from API
    async function fetchData() {
        try {
            const [airportsRes, airlinesRes, flightsRes, passengersRes, employeesRes, gatesRes] = await Promise.all([
                fetch(`${API_BASE_URL}/airports`),
                fetch(`${API_BASE_URL}/airlines`),
                fetch(`${API_BASE_URL}/flights`),
                fetch(`${API_BASE_URL}/passengers`),
                fetch(`${API_BASE_URL}/employees`),
                fetch(`${API_BASE_URL}/gates`)
            ]);

            airports = await airportsRes.json();
            airlines = await airlinesRes.json();
            flights = await flightsRes.json();
            passengers = await passengersRes.json();
            employees = await employeesRes.json();
            gates = await gatesRes.json();

            // Initialize UI after data is loaded
            initializeUI();
        } catch (error) {
            console.error('Error fetching data from API:', error);
            console.log('Using fallback mode - please ensure server is running');
            // Fallback to mock data if API is not available
            useFallbackData();
            initializeUI();
        }
    }

    // Fallback mock data if server is not running
    function useFallbackData() {
        airports = [
            { id: 'SKY', name: 'SkyPort International', city: 'Aviation City', country: 'USA' },
            { id: 'LHR', name: 'Heathrow Airport', city: 'London', country: 'UK' },
            { id: 'DXB', name: 'Dubai International', city: 'Dubai', country: 'UAE' },
            { id: 'HND', name: 'Haneda Airport', city: 'Tokyo', country: 'Japan' }
        ];

        airlines = [
            { id: 1, name: 'British Airways', est: 1974 },
            { id: 2, name: 'Emirates', est: 1985 },
            { id: 3, name: 'Delta', est: 1925 },
            { id: 4, name: 'Japan Airlines', est: 1951 }
        ];

        flights = [
            { no: 'BA145', status: 'Boarding', time: '10:30', from: 'SKY', to: 'LHR', airline: 'British Airways' },
            { no: 'EK201', status: 'On Time', time: '11:30', from: 'SKY', to: 'DXB', airline: 'Emirates' },
            { no: 'DL101', status: 'Cancelled', time: '12:45', from: 'SKY', to: 'JFK', airline: 'Delta' },
            { no: 'JL407', status: 'On Time', time: '11:25', from: 'HND', to: 'SKY', airline: 'Japan Airlines' }
        ];

        passengers = [
            { id: 'P001', first: 'John', last: 'Doe', dob: '1985-05-12', address: '123 Main St' },
            { id: 'P002', first: 'Jane', last: 'Smith', dob: '1990-08-22', address: '456 Oak Ave' }
        ];

        employees = [
            { id: 1001, first: 'Alice', last: 'Johnson', title: 'Manager', salary: 75000, airport: 'SKY' },
            { id: 1002, first: 'Bob', last: 'Williams', title: 'Security', salary: 45000, airport: 'SKY' }
        ];

        gates = [
            { no: 'A1', airport: 'SKY', terminal: 'T1', status: 'Open' },
            { no: 'B2', airport: 'SKY', terminal: 'T2', status: 'Closed' }
        ];
    }

    // --- SHARED LOGIC (Theme Toggle) - Runs immediately on page load ---
    const themeToggle = document.getElementById('theme-toggle');
    const body = document.body;

    // Apply saved theme immediately (before data loads)
    const savedTheme = localStorage.getItem('theme');
    if (savedTheme === 'dark') {
        body.classList.add('dark-mode');
    }

    // Set up theme toggle listener
    if (themeToggle) {
        themeToggle.addEventListener('click', () => {
            body.classList.toggle('dark-mode');
            if (body.classList.contains('dark-mode')) {
                localStorage.setItem('theme', 'dark');
            } else {
                localStorage.setItem('theme', 'light');
            }
        });
    }

    function initializeUI() {

        // --- FLIGHT BOARD LOGIC (Only on Flight/Index pages) ---
        const flightList = document.getElementById('flight-list');
        const tabs = document.querySelectorAll('.tab-btn');
        const lastUpdated = document.getElementById('last-updated');

        if (flightList && lastUpdated) {
            // Use mock flights for display
            const departures = flights.filter(f => f.from === 'SKY').map(f => ({
                time: f.time, flight: f.no, dest: f.to, airline: f.airline, gate: 'A12', status: f.status,
                statusClass: f.status === 'Boarding' ? 'status-boarding' : (f.status === 'Cancelled' ? 'status-cancelled' : 'status-ontime')
            }));

            const arrivals = flights.filter(f => f.to === 'SKY').map(f => ({
                time: f.time, flight: f.no, dest: f.from, airline: f.airline, gate: 'B05', status: 'Landed', statusClass: 'status-ontime'
            }));

            function renderFlights(type) {
                flightList.innerHTML = '';
                const data = type === 'departures' ? departures : arrivals;
                flightList.style.opacity = '0';
                setTimeout(() => {
                    data.forEach(flight => {
                        const row = document.createElement('div');
                        row.className = 'flight-item';
                        row.innerHTML = `
                        <span class="flight-time">${flight.time}</span>
                        <span class="flight-number">${flight.flight}</span>
                        <span class="flight-dest">${flight.dest}</span>
                        <span class="flight-airline">${flight.airline}</span>
                        <span class="flight-gate">${flight.gate}</span>
                        <span class="flight-status"><span class="status-badge ${flight.statusClass}">${flight.status}</span></span>
                    `;
                        flightList.appendChild(row);
                    });
                    flightList.style.opacity = '1';
                }, 200);
            }

            tabs.forEach(tab => {
                tab.addEventListener('click', () => {
                    tabs.forEach(t => t.classList.remove('active'));
                    tab.classList.add('active');
                    renderFlights(tab.dataset.tab);
                });
            });

            renderFlights('departures');

            function updateTime() {
                const now = new Date();
                lastUpdated.textContent = now.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
            }
            updateTime();
            setInterval(updateTime, 60000);
        }

        // --- ADMIN PORTAL LOGIC ---
        if (document.body.classList.contains('admin-body')) {

            // Helper to render table
            function renderTable(tableId, data, columns) {
                const table = document.getElementById(tableId);
                if (!table) return; // Table not on this page

                const tbody = table.querySelector('tbody');
                tbody.innerHTML = '';
                data.forEach(item => {
                    const tr = document.createElement('tr');
                    columns.forEach(col => {
                        const td = document.createElement('td');
                        td.textContent = item[col];
                        tr.appendChild(td);
                    });
                    // Action Column
                    const actionTd = document.createElement('td');
                    actionTd.innerHTML = `<button class="btn-secondary" style="padding: 0.25rem 0.5rem; font-size: 0.8rem;"><i class="fa-solid fa-trash"></i></button>`;
                    tr.appendChild(actionTd);
                    tbody.appendChild(tr);
                });
            }

            // Detect which page we are on and render appropriate table
            renderTable('airport-table', airports, ['id', 'name', 'city', 'country']);
            renderTable('airline-table', airlines, ['id', 'name', 'est']);
            renderTable('flight-table', flights, ['no', 'status', 'time', 'to', 'airline']);
            renderTable('passenger-table', passengers, ['id', 'first', 'dob', 'address']);
            renderTable('employee-table', employees, ['id', 'first', 'title', 'salary', 'airport']);
            renderTable('gate-table', gates, ['no', 'airport', 'terminal', 'status']);

            // Modal Logic
            const modal = document.getElementById('admin-modal');
            if (modal) {
                const closeModal = document.querySelector('.close-modal');
                const modalTitle = document.getElementById('modal-title');
                const modalFields = document.getElementById('modal-fields');
                const adminForm = document.getElementById('admin-form');

                window.openModal = function (type) {
                    modal.style.display = 'flex';
                    modalTitle.textContent = `Add New ${type.charAt(0).toUpperCase() + type.slice(1)}`;
                    modalFields.innerHTML = ''; // Clear previous fields

                    // Generate fields based on type (Simplified)
                    let fields = [];
                    if (type === 'airport') fields = ['ID', 'Name', 'City', 'Country'];
                    else if (type === 'airline') fields = ['Name', 'Est. Year'];
                    else if (type === 'flight') fields = ['Flight No', 'Status', 'Time', 'Airline'];
                    else fields = ['Name', 'ID'];

                    fields.forEach(field => {
                        const div = document.createElement('div');
                        div.className = 'input-group';
                        div.innerHTML = `<label>${field}</label><input type="text" placeholder="Enter ${field}">`;
                        modalFields.appendChild(div);
                    });
                };

                closeModal.addEventListener('click', () => {
                    modal.style.display = 'none';
                });

                window.onclick = function (event) {
                    if (event.target == modal) {
                        modal.style.display = 'none';
                    }
                };

                adminForm.addEventListener('submit', (e) => {
                    e.preventDefault();
                    alert('Record added successfully! (Simulation)');
                    modal.style.display = 'none';
                });
            }
        }

        // Navbar Scroll Effect (Shared)
        const navbar = document.querySelector('.navbar');
        if (navbar && !document.body.classList.contains('admin-body')) {
            window.addEventListener('scroll', () => {
                if (window.scrollY > 50) {
                    navbar.style.boxShadow = '0 4px 6px -1px rgba(0, 0, 0, 0.1)';
                    navbar.style.backgroundColor = 'rgba(255, 255, 255, 0.98)';
                } else {
                    navbar.style.boxShadow = '0 4px 6px -1px rgba(0, 0, 0, 0.05)';
                    navbar.style.backgroundColor = 'rgba(255, 255, 255, 0.95)';
                }
            });
        }
    } // End of initializeUI function

    // Start fetching data when page loads
    fetchData();
});
