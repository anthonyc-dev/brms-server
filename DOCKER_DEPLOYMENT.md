# BRMS API - Docker Deployment Guide

This guide provides instructions for deploying the Barangay Record Management System API using Docker in production.

## Table of Contents

- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Configuration](#configuration)
- [Deployment](#deployment)
- [Management Commands](#management-commands)
- [Monitoring](#monitoring)
- [Backup & Restore](#backup--restore)
- [Troubleshooting](#troubleshooting)
- [Security Considerations](#security-considerations)

## Prerequisites

- Docker Engine 20.10+ installed
- Docker Compose 2.0+ installed
- At least 2GB of available RAM
- 10GB of available disk space
- Port 8000 (app), 3306 (MySQL), 6379 (Redis) available

### Installing Docker

**Windows/Mac:**
Download and install [Docker Desktop](https://www.docker.com/products/docker-desktop)

**Linux:**
```bash
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker $USER
```

## Quick Start

### 1. Clone the Repository

```bash
git clone <repository-url>
cd brms-api-main
```

### 2. Configure Environment

```bash
# Copy the production environment template
cp .env.production .env

# Edit .env with your configuration
nano .env  # or use your preferred editor
```

**Important:** Update these values in `.env`:
- `APP_KEY` - Generate with: `php artisan key:generate` or use online generator
- `DB_PASSWORD` - Strong database password
- `DB_ROOT_PASSWORD` - Strong root password
- `MAIL_*` - Your email configuration
- `GOOGLE_DRIVE_CLIENT_ID` & `GOOGLE_DRIVE_CLIENT_SECRET` - Your Google Drive credentials

### 3. Deploy

**Linux/Mac:**
```bash
chmod +x deploy.sh
./deploy.sh
```

**Windows:**
```cmd
deploy.bat
```

The application will be available at: http://localhost:8000

## Configuration

### Environment Variables

Key environment variables in `.env`:

```bash
# Application
APP_NAME="Barangay Record Management System"
APP_ENV=production
APP_DEBUG=false
APP_URL=http://your-domain.com

# Database
DB_DATABASE=brms_api
DB_USERNAME=brms_user
DB_PASSWORD=your_secure_password
DB_ROOT_PASSWORD=your_root_password

# Cache & Queue
CACHE_STORE=redis
QUEUE_CONNECTION=redis
SESSION_DRIVER=redis

# Mail
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=your_email@gmail.com
MAIL_PASSWORD=your_app_password
MAIL_ENCRYPTION=tls

# Ports
APP_PORT=8000
DB_PORT=3306
REDIS_PORT=6379
PMA_PORT=8080
```

### Docker Services

The deployment includes:

1. **app** - Laravel application (PHP 8.2-FPM + Nginx)
2. **mysql** - MySQL 8.0 database
3. **redis** - Redis cache and queue storage
4. **phpmyadmin** - Database management (optional)

## Deployment

### Production Deployment

```bash
# Build and start services
docker-compose up -d --build

# Check service status
docker-compose ps

# View logs
docker-compose logs -f app
```

### Development Deployment

```bash
# Use development override
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up -d

# This enables:
# - Debug mode
# - Code hot-reload
# - Development tools
```

### Scaling Queue Workers

```bash
# Scale queue workers to 4 instances
docker-compose up -d --scale app=1

# Edit supervisor config to increase workers
# File: docker/supervisor/supervisord.conf
# Change: numprocs=4
```

## Management Commands

### Application Commands

```bash
# Access application shell
docker-compose exec app sh

# Run artisan commands
docker-compose exec app php artisan <command>

# Clear all caches
docker-compose exec app php artisan optimize:clear

# Optimize for production
docker-compose exec app php artisan optimize

# Run migrations
docker-compose exec app php artisan migrate

# Rollback migrations
docker-compose exec app php artisan migrate:rollback

# Create admin user
docker-compose exec app php artisan tinker
>>> App\Models\Admin::create([...])
```

### Database Commands

```bash
# Access MySQL shell
docker-compose exec mysql mysql -u root -p

# Backup database
docker-compose exec mysql mysqldump -u root -p brms_api > backup.sql

# Restore database
docker-compose exec -T mysql mysql -u root -p brms_api < backup.sql

# Access via PHPMyAdmin
docker-compose --profile tools up -d phpmyadmin
# Then visit: http://localhost:8080
```

### Container Management

```bash
# Start services
docker-compose up -d

# Stop services
docker-compose down

# Restart services
docker-compose restart

# Rebuild and restart
docker-compose up -d --build --force-recreate

# View logs
docker-compose logs -f [service_name]

# Remove all containers and volumes (WARNING: Data loss!)
docker-compose down -v
```

## Monitoring

### Health Check

```bash
# Check application health
curl http://localhost:8000/api/health

# Expected response:
# {"status":"healthy","database":"connected","timestamp":"..."}
```

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f app
docker-compose logs -f mysql
docker-compose logs -f redis

# Last 100 lines
docker-compose logs --tail=100 app

# Laravel logs (from inside container)
docker-compose exec app tail -f storage/logs/laravel.log

# Queue worker logs
docker-compose exec app tail -f storage/logs/queue-worker.log

# Scheduler logs
docker-compose exec app tail -f storage/logs/scheduler.log
```

### Resource Usage

```bash
# View container stats
docker stats

# View disk usage
docker system df

# Clean up unused resources
docker system prune -a
```

## Backup & Restore

### Database Backup

```bash
# Create backup directory
mkdir -p backups

# Backup database
docker-compose exec mysql mysqldump \
  -u root -p${DB_ROOT_PASSWORD} \
  --databases brms_api \
  --routines --triggers --events \
  > backups/brms_api_$(date +%Y%m%d_%H%M%S).sql

# Automated backup script
cat > backup.sh << 'EOF'
#!/bin/bash
BACKUP_DIR="./backups"
DATE=$(date +%Y%m%d_%H%M%S)
mkdir -p $BACKUP_DIR
docker-compose exec -T mysql mysqldump \
  -u root -p${DB_ROOT_PASSWORD} \
  --databases brms_api \
  --routines --triggers --events \
  > $BACKUP_DIR/brms_api_$DATE.sql
echo "Backup created: $BACKUP_DIR/brms_api_$DATE.sql"
EOF
chmod +x backup.sh
```

### Database Restore

```bash
# Restore from backup
docker-compose exec -T mysql mysql -u root -p${DB_ROOT_PASSWORD} < backups/backup_file.sql
```

### File Storage Backup

```bash
# Backup uploaded files
tar -czf backups/storage_$(date +%Y%m%d_%H%M%S).tar.gz storage/app/public/

# Restore uploaded files
tar -xzf backups/storage_YYYYMMDD_HHMMSS.tar.gz
```

### Full Backup

```bash
# Backup everything (database + files)
./backup.sh
tar -czf backups/storage_$(date +%Y%m%d_%H%M%S).tar.gz storage/app/public/
```

## Troubleshooting

### Application Won't Start

```bash
# Check container status
docker-compose ps

# View error logs
docker-compose logs app

# Rebuild containers
docker-compose down
docker-compose up -d --build
```

### Database Connection Issues

```bash
# Check MySQL is running
docker-compose ps mysql

# Check MySQL logs
docker-compose logs mysql

# Test connection
docker-compose exec app php artisan tinker
>>> DB::connection()->getPdo();

# Verify environment variables
docker-compose exec app env | grep DB_
```

### Permission Issues

```bash
# Fix storage permissions
docker-compose exec app chown -R www-data:www-data /var/www/html/storage
docker-compose exec app chmod -R 775 /var/www/html/storage

# Fix bootstrap cache permissions
docker-compose exec app chown -R www-data:www-data /var/www/html/bootstrap/cache
docker-compose exec app chmod -R 775 /var/www/html/bootstrap/cache
```

### Out of Memory

```bash
# Increase memory limits in docker/php/php.ini
memory_limit = 1G

# Rebuild container
docker-compose up -d --build app
```

### Queue Jobs Not Processing

```bash
# Check queue workers
docker-compose exec app ps aux | grep queue

# Restart supervisor
docker-compose exec app supervisorctl restart laravel-queue-worker:*

# View queue worker logs
docker-compose exec app tail -f storage/logs/queue-worker.log

# Check failed jobs
docker-compose exec app php artisan queue:failed

# Retry failed jobs
docker-compose exec app php artisan queue:retry all
```

### Redis Connection Issues

```bash
# Check Redis is running
docker-compose ps redis

# Test Redis connection
docker-compose exec redis redis-cli ping
# Should return: PONG

# Test from application
docker-compose exec app php artisan tinker
>>> Cache::put('test', 'value');
>>> Cache::get('test');
```

## Security Considerations

### Production Checklist

- [ ] Set `APP_DEBUG=false` in `.env`
- [ ] Set `APP_ENV=production` in `.env`
- [ ] Generate a strong `APP_KEY`
- [ ] Use strong database passwords
- [ ] Enable HTTPS (use reverse proxy like Nginx/Traefik)
- [ ] Set up firewall rules
- [ ] Enable Redis password if exposed
- [ ] Regular security updates
- [ ] Regular backups
- [ ] Monitor logs for suspicious activity
- [ ] Limit exposed ports
- [ ] Use environment-specific .env files
- [ ] Never commit .env to version control

### SSL/HTTPS Setup

For production, use a reverse proxy:

```yaml
# Example with Traefik
services:
  traefik:
    image: traefik:v2.9
    command:
      - "--providers.docker=true"
      - "--entrypoints.web.address=:80"
      - "--entrypoints.websecure.address=:443"
      - "--certificatesresolvers.letsencrypt.acme.email=your@email.com"
      - "--certificatesresolvers.letsencrypt.acme.storage=/letsencrypt/acme.json"
      - "--certificatesresolvers.letsencrypt.acme.httpchallenge.entrypoint=web"
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
      - ./letsencrypt:/letsencrypt

  app:
    labels:
      - "traefik.enable=true"
      - "traefik.http.routers.app.rule=Host(`your-domain.com`)"
      - "traefik.http.routers.app.entrypoints=websecure"
      - "traefik.http.routers.app.tls.certresolver=letsencrypt"
```

### Network Security

```bash
# Restrict MySQL and Redis to internal network only
# Remove port mappings from docker-compose.yml for mysql and redis
# They will only be accessible from within the Docker network
```

## Performance Tuning

### OPcache Configuration

Edit [docker/php/opcache.ini](docker/php/opcache.ini):
```ini
opcache.memory_consumption=512
opcache.max_accelerated_files=30000
```

### MySQL Optimization

Edit [docker/mysql/my.cnf](docker/mysql/my.cnf):
```ini
innodb_buffer_pool_size = 2G  # 50-80% of available RAM
max_connections = 500
```

### Redis Configuration

```bash
# Add to docker-compose.yml redis service
command: redis-server --maxmemory 512mb --maxmemory-policy allkeys-lru
```

## Updating the Application

```bash
# Pull latest changes
git pull origin main

# Rebuild containers
docker-compose down
docker-compose up -d --build

# Run migrations
docker-compose exec app php artisan migrate --force

# Clear and cache
docker-compose exec app php artisan optimize
```

## Support

For issues and questions:
- Check logs: `docker-compose logs -f`
- Review [Troubleshooting](#troubleshooting) section
- Check Laravel documentation: https://laravel.com/docs

## License

This project is licensed under the MIT License.
