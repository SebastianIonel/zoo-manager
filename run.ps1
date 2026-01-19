param(
    [string]$Command = "help"
)

$CONTAINER_NAME = "bdd-proiect"
$ORACLE_PWD = "password"

function Show-Help {
    Write-Host "`n=== ZooManager Setup Script ===" -ForegroundColor Cyan
    Write-Host "`nAvailable commands:" -ForegroundColor Yellow
    Write-Host "  .\run.ps1 install-db      - Start Oracle Database container"
    Write-Host "  .\run.ps1 setup-db        - Create tables and load fixtures"
    Write-Host "  .\run.ps1 init-procedures - Load stored procedures"
    Write-Host "  .\run.ps1 run-app         - Build and run the Streamlit app"
    Write-Host "  .\run.ps1 clean           - Drop all tables"
    Write-Host "  .\run.ps1 stop-db         - Stop and remove Oracle container"
    Write-Host "  .\run.ps1 all             - Full setup (install, setup, init, run)"
    Write-Host "  .\run.ps1 help            - Show this help message"
    Write-Host ""
}

function Install-Database {
    Write-Host "`n[1/4] Starting Oracle Database Container..." -ForegroundColor Green
    
    $existing = docker ps -a --filter "name=$CONTAINER_NAME" --format "{{.Names}}"
    
    if ($existing -eq $CONTAINER_NAME) {
        Write-Host "Container $CONTAINER_NAME already exists. Starting it..." -ForegroundColor Yellow
        docker start $CONTAINER_NAME
        Write-Host "Waiting 10 seconds for database to be ready..." -ForegroundColor Yellow
        Start-Sleep -Seconds 10
    } else {
        Write-Host "Creating new Oracle XE container..." -ForegroundColor Yellow
        docker run -d `
            --name $CONTAINER_NAME `
            -p 1521:1521 `
            -e ORACLE_PWD=$ORACLE_PWD `
            container-registry.oracle.com/database/express:21.3.0-xe
        
        Write-Host "Waiting 60 seconds for Oracle to initialize..." -ForegroundColor Yellow
        Start-Sleep -Seconds 60
    }
    
    Write-Host " Database ready!" -ForegroundColor Green
}

function Setup-Database {
    Write-Host "`n[2/4] Creating tables and loading fixtures..." -ForegroundColor Green
    
    Write-Host "Creating tables..." -ForegroundColor Yellow
    $tables = @(
        "Species.sql",
        "Habitats.sql",
        "Animals.sql",
        "VeterinaryRecords.sql",
        "FoodInventory.sql",
        "FeedingSchedules.sql",
        "HabitatCompatibility.sql"
    )
    
    $tempSql = New-TemporaryFile
    "SET SQLBLANKLINES ON;" | Out-File -FilePath $tempSql -Encoding ASCII
    
    foreach ($table in $tables) {
        Write-Host "  - Creating $table" -ForegroundColor Gray
        "PROMPT Creating table from $table..." | Out-File -FilePath $tempSql -Append -Encoding ASCII
        Get-Content "db\tables\$table" | Out-File -FilePath $tempSql -Append -Encoding ASCII
        "" | Out-File -FilePath $tempSql -Append -Encoding ASCII
    }
    
    Write-Host "Creating triggers..." -ForegroundColor Yellow
    Get-ChildItem "db\triggers\*.sql" | ForEach-Object {
        Write-Host "  - Creating $($_.Name)" -ForegroundColor Gray
        "PROMPT Creating trigger from $($_.Name)..." | Out-File -FilePath $tempSql -Append -Encoding ASCII
        Get-Content $_.FullName | Out-File -FilePath $tempSql -Append -Encoding ASCII
        "" | Out-File -FilePath $tempSql -Append -Encoding ASCII
    }
    
    "EXIT;" | Out-File -FilePath $tempSql -Append -Encoding ASCII
    
    Get-Content $tempSql | docker exec -i $CONTAINER_NAME sqlplus -S system/$ORACLE_PWD@//localhost:1521/XEPDB1
    Remove-Item $tempSql
    
    Write-Host "Loading fixtures..." -ForegroundColor Yellow
    $fixtures = @(
        "Species.sql",
        "Habitats.sql",
        "Animals.sql",
        "FoodInventory.sql",
        "VeterinaryRecords.sql",
        "FeedingSchedules.sql",
        "HabitatCompatibility.sql"
    )
    
    $tempSql = New-TemporaryFile
    "SET SERVEROUTPUT ON;" | Out-File -FilePath $tempSql -Encoding ASCII
    "SET DEFINE OFF;" | Out-File -FilePath $tempSql -Append -Encoding ASCII
    
    foreach ($fixture in $fixtures) {
        Write-Host "  - Loading $fixture" -ForegroundColor Gray
        "PROMPT Loading $fixture..." | Out-File -FilePath $tempSql -Append -Encoding ASCII
        Get-Content "db\fixtures\$fixture" | Out-File -FilePath $tempSql -Append -Encoding ASCII
        "" | Out-File -FilePath $tempSql -Append -Encoding ASCII
    }
    
    "EXIT;" | Out-File -FilePath $tempSql -Append -Encoding ASCII
    
    Get-Content $tempSql | docker exec -i $CONTAINER_NAME sqlplus -S system/$ORACLE_PWD@//localhost:1521/XEPDB1
    Remove-Item $tempSql
    
    Write-Host "✓ Database setup complete!" -ForegroundColor Green
}

function Initialize-Procedures {
    Write-Host "`n[3/4] Loading stored procedures..." -ForegroundColor Green
    
    $procedures = Get-ChildItem "db\procedures\*.sql"
    
    $tempSql = New-TemporaryFile
    "SET SERVEROUTPUT ON;" | Out-File -FilePath $tempSql -Encoding ASCII
    
    foreach ($proc in $procedures) {
        Write-Host "  - Loading $($proc.Name)" -ForegroundColor Gray
        "PROMPT Loading $($proc.Name)..." | Out-File -FilePath $tempSql -Append -Encoding ASCII
        Get-Content $proc.FullName | Out-File -FilePath $tempSql -Append -Encoding ASCII
        "" | Out-File -FilePath $tempSql -Append -Encoding ASCII
    }
    
    "EXIT;" | Out-File -FilePath $tempSql -Append -Encoding ASCII
    
    Get-Content $tempSql | docker exec -i $CONTAINER_NAME sqlplus -S system/$ORACLE_PWD@//localhost:1521/XEPDB1
    Remove-Item $tempSql
    
    Write-Host "✓ Procedures loaded!" -ForegroundColor Green
}

function Run-Application {
    Write-Host "`n[4/4] Starting Application..." -ForegroundColor Green
    
    $appContainer = "zoo-app"
    docker stop $appContainer 2>$null
    docker rm $appContainer 2>$null
    
    Write-Host "Building and starting Streamlit app..." -ForegroundColor Yellow
    
    $hostIP = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -like "192.168.*" -or $_.IPAddress -like "10.*" } | Select-Object -First 1).IPAddress
    if (-not $hostIP) {
        $hostIP = "host.docker.internal"
    }
    
    docker build -t zoo-app app/
    docker run -d `
        --name $appContainer `
        -p 8501:8501 `
        -e DB_HOST=$hostIP `
        zoo-app
    
    Write-Host "`n✓ Application started!" -ForegroundColor Green
    Write-Host "`nAccess the dashboard at: " -NoNewline
    Write-Host "http://localhost:8501" -ForegroundColor Cyan
    Write-Host "`nTo view app logs:" -ForegroundColor Yellow
    Write-Host "  docker logs -f $appContainer"
}

function Clean-Database {
    Write-Host "`nDropping all tables..." -ForegroundColor Yellow
    
    $dropSql = @"
DROP TABLE HABITAT_COMPATIBILITY CASCADE CONSTRAINTS;
DROP TABLE FEEDING_SCHEDULES CASCADE CONSTRAINTS;
DROP TABLE FOOD_INVENTORY CASCADE CONSTRAINTS;
DROP TABLE VETERINARY_RECORDS CASCADE CONSTRAINTS;
DROP TABLE ANIMALS CASCADE CONSTRAINTS;
DROP TABLE HABITATS CASCADE CONSTRAINTS;
DROP TABLE SPECIES CASCADE CONSTRAINTS;
EXIT;
"@
    
    $dropSql | docker exec -i $CONTAINER_NAME sqlplus -S system/$ORACLE_PWD@//localhost:1521/XEPDB1
    Write-Host "✓ Tables dropped!" -ForegroundColor Green
}

function Stop-Database {
    Write-Host "`nStopping and removing database container..." -ForegroundColor Yellow
    docker stop $CONTAINER_NAME 2>$null
    docker rm $CONTAINER_NAME 2>$null
    Write-Host "✓ Database container removed!" -ForegroundColor Green
}

function Run-All {
    Write-Host "`n=== Full ZooManager Setup ===" -ForegroundColor Cyan
    Install-Database
    Clean-Database
    Setup-Database
    Initialize-Procedures
    Run-Application
    
    Write-Host "`n=== Setup Complete! ===" -ForegroundColor Green
    Write-Host "`nYour ZooManager system is now running!" -ForegroundColor Cyan
    Write-Host "Dashboard: " -NoNewline
    Write-Host "http://localhost:8501" -ForegroundColor Cyan
    Write-Host "`nUseful commands:" -ForegroundColor Yellow
    Write-Host "  docker logs -f zoo-app        - View app logs"
    Write-Host "  docker logs -f $CONTAINER_NAME  - View database logs"
    Write-Host "  .\run.ps1 stop-db             - Stop the database"
    Write-Host ""
}

switch ($Command.ToLower()) {
    "install-db" { Install-Database }
    "setup-db" { Setup-Database }
    "init-procedures" { Initialize-Procedures }
    "run-app" { Run-Application }
    "clean" { Clean-Database }
    "stop-db" { Stop-Database }
    "all" { Run-All }
    default { Show-Help }
}
