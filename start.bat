@echo off
echo 🛡️ PhishGuard AI - Starting Complete System
echo ============================================
echo.

echo 🚀 Starting Node.js Backend (User Management)...
start "PhishGuard Node.js Backend" cmd /k "cd nodejs-backend && npm start"
timeout /t 3 /nobreak >nul

echo 🚀 Starting Python Backend (AI Detection)...
start "PhishGuard Python Backend" cmd /k "cd backend && python app.py"
timeout /t 3 /nobreak >nul

echo 🚀 Starting React Frontend...
start "PhishGuard React Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ✅ All services started successfully!
echo =====================================
echo.
echo 🌐 Services running on:
echo - Node.js Backend: http://localhost:3000
echo - Python Backend: http://localhost:5000
echo - React Frontend: http://localhost:5173
echo.
echo 🛡️ Browser Extension:
echo 1. Open Chrome → chrome://extensions/
echo 2. Enable "Developer mode"
echo 3. Click "Load unpacked"
echo 4. Select "web-extension" folder
echo.
echo 📋 Database Setup:
echo - Create MySQL database: WebUsers
echo - Host: localhost, Port: 3309
echo - Username: root, Password: root
echo.

pause



