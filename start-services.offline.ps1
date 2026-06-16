# Windows PowerShell script to start Jira, Jenkins, and Confluence in an offline/closed network environment

Set-Location -Path $PSScriptRoot
Write-Host "Starting Jira, Jenkins, Confluence containers for offline environment..." -ForegroundColor Green

docker compose -f docker-compose.offline.yml up -d

docker compose -f docker-compose.offline.yml ps

Write-Host "Services are starting. Open the following URLs in your browser:" -ForegroundColor Yellow
Write-Host "- Jenkins: http://localhost:8080"
Write-Host "- Jira: http://localhost:8081"
Write-Host "- Confluence: http://localhost:8090"