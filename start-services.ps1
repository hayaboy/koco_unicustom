# Windows PowerShell script to start Jira, Jenkins, and Confluence using Docker Compose

Set-Location -Path $PSScriptRoot
Write-Host "Starting Jira, Jenkins, Confluence containers..." -ForegroundColor Green

docker compose up -d

docker compose ps

Write-Host "Services are starting. Open the following URLs in your browser:" -ForegroundColor Yellow
Write-Host "- Jenkins: http://localhost:8080"
Write-Host "- Jira: http://localhost:8081"
Write-Host "- Confluence: http://localhost:8090"