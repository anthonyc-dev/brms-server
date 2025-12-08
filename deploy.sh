#!/bin/bash

# BRMS API Deployment Script
# This script handles the initial deployment and setup of the application

set -e

echo "=========================================="
echo "BRMS API - Production Deployment"
echo "=========================================="

# Check if .env file exists
if [ ! -f .env ]; then
    echo "Error: .env file not found!"
    echo "Please copy .env.production to .env and configure it first."
    exit 1
fi

# Create required directories
echo "Creating required directories..."
mkdir -p storage/app/public/uploads/valid_ids
mkdir -p storage/app/public/profiles
mkdir -p storage/app/backups
mkdir -p storage/framework/{sessions,views,cache}
mkdir -p storage/logs
mkdir -p bootstrap/cache

# Build and start containers
echo "Building Docker images..."
docker-compose build --no-cache

echo "Starting containers..."
docker-compose up -d

# Wait for MySQL to be ready
echo "Waiting for MySQL to be ready..."
sleep 20

# Run migrations and seeders
echo "Running database migrations..."
docker-compose exec app php artisan migrate --force

echo "Clearing caches..."
docker-compose exec app php artisan config:clear
docker-compose exec app php artisan cache:clear
docker-compose exec app php artisan route:clear
docker-compose exec app php artisan view:clear

echo "Optimizing for production..."
docker-compose exec app php artisan config:cache
docker-compose exec app php artisan route:cache
docker-compose exec app php artisan view:cache

echo "Creating storage link..."
docker-compose exec app php artisan storage:link

echo "Setting permissions..."
docker-compose exec app chown -R www-data:www-data /var/www/html/storage
docker-compose exec app chmod -R 775 /var/www/html/storage

echo "=========================================="
echo "Deployment completed successfully!"
echo "=========================================="
echo "Application URL: http://localhost:8000"
echo "PHPMyAdmin URL: http://localhost:8080 (use --profile tools)"
echo ""
echo "To view logs: docker-compose logs -f app"
echo "To stop: docker-compose down"
echo "=========================================="
