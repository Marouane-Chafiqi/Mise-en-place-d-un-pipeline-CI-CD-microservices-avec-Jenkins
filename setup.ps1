# Windows PowerShell : clone le projet + lance SonarQube
git clone https://github.com/lachgar/jenkins2.git
docker compose -f sonarqube-compose.yml up -d
docker ps
Write-Host "SonarQube : http://localhost:9999 (admin/admin) - attends ~1-2 min"
