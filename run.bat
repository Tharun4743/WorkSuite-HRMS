@echo off
echo Starting Work Suite HRMS (Dayflow)...

if not exist "dayflow\server\node_modules" (
    echo Installing server dependencies...
    cd dayflow\server
    call npm install
    cd ..\..
)

if not exist "dayflow\client\node_modules" (
    echo Installing client dependencies...
    cd dayflow\client
    call npm install
    cd ..\..
)

echo Launching Express API server and Vite client...
start "WorkSuite-HRMS Server" cmd /k "cd dayflow\server && npm run dev"
start "WorkSuite-HRMS Client" cmd /k "cd dayflow\client && npm run dev"
