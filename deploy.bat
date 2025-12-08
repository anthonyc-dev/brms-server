@echo off
REM BRMS API Deployment Script for Windows
REM This script handles the initial deployment and setup of the application

echo ==========================================
echo BRMS API - Production Deployment
echo ==========================================

REM Check if .env file exists
if not exist ".env" (
    echo Error: .env file not found!
    echo Please copy .env.production to .env and configure it first.
    exit /b 1
)

REM Create required directories
echo Creating required directories...
if not exist "storage\app\public\uploads\valid_ids" mkdir "storage\app\public\uploads\valid_ids"
if not exist "storage\app\public\profiles" mkdir "storage\app\public\profiles"
if not exist "storage\app\backups" mkdir "storage\app\backups"
if not exist "storage\framework\sessions" mkdir "storage\framework\sessions"
if not exist "storage\framework\views" mkdir "storage\framework\views"
if not exist "storage\framework\cache" mkdir "storage\framework\cache"
if not exist "storage\logs" mkdir "storage\logs"
if not exist "bootstrap\cache" mkdir "bootstrap\cache"

REM Build and start containers
echo Building Docker images...
docker-compose build --no-cache

echo Starting containers...
docker-compose up -d

REM Wait for MySQL to be ready
echo Waiting for MySQL to be ready...
timeout /t 20 /nobreak

REM Run migrations and seeders
echo Running database migrations...
docker-compose exec app php artisan migrate --force

echo Clearing caches...
docker-compose exec app php artisan config:clear
docker-compose exec app php artisan cache:clear
docker-compose exec app php artisan route:clear
docker-compose exec app php artisan view:clear

echo Optimizing for production...
docker-compose exec app php artisan config:cache
docker-compose exec app php artisan route:cache
docker-compose exec app php artisan view:cache

echo Creating storage link...
docker-compose exec app php artisan storage:link

echo Setting permissions...
docker-compose exec app chown -R www-data:www-data /var/www/html/storage
docker-compose exec app chmod -R 775 /var/www/html/storage

echo ==========================================
echo Deployment completed successfully!
echo ==========================================
echo Application URL: http://localhost:8000
echo PHPMyAdmin URL: http://localhost:8080 (use --profile tools)
echo.
echo To view logs: docker-compose logs -f app
echo To stop: docker-compose down
echo ==========================================
pause
