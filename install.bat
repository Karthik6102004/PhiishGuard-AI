@echo off
echo 🛡️ PhishGuard AI - Installation Script
echo =====================================
echo.

echo 📋 Installing dependencies...
echo.

echo 📦 Installing Node.js backend dependencies...
cd nodejs-backend
npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install Node.js dependencies
    pause
    exit /b 1
)
echo ✅ Node.js backend dependencies installed

echo.
echo 📦 Installing React frontend dependencies...
cd ../frontend
npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install React dependencies
    pause
    exit /b 1
)
echo ✅ React frontend dependencies installed

echo.
echo 🐍 Installing Python backend dependencies...
cd ../backend
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo ❌ Failed to install Python dependencies
    pause
    exit /b 1
)
echo ✅ Python backend dependencies installed

echo.
echo ⚙️ Setting up configuration...
cd ../nodejs-backend
if not exist .env (
    if exist env.example (
        copy env.example .env
        echo ✅ Created .env file
    )
)

echo.
echo 🎉 Installation Complete!
echo =========================
echo.
echo 📋 Next Steps:
echo 1. Setup MySQL database (WebUsers)
echo 2. Run: start.bat
echo 3. Install browser extension
echo.
echo 🚀 Services will run on:
echo - Node.js Backend: http://localhost:3000
echo - Python Backend: http://localhost:5000
echo - React Frontend: http://localhost:5173
echo.

pause



