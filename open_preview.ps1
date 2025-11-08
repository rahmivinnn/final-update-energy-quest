Write-Host "Starting Energy Quest Level 1 server..."
Write-Host "Server will be available at http://localhost:8001"
Write-Host "Press Ctrl+C to stop the server"
Start-Process "http://localhost:8001"
node server.js