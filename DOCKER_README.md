# BRMS API - Docker Quick Start

Production-ready Docker configuration for the Barangay Record Management System API.

## Architecture

```
┌─────────────────────────────────────────────────────────┐
│                     Docker Network                       │
│                                                          │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │   App        │  │   MySQL      │  │   Redis      │  │
│  │ PHP 8.2-FPM  │  │   8.0        │  │   7-alpine   │  │
│  │   + Nginx    │  │              │  │              │  │
│  │ + Supervisor │  │              │  │              │  │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘  │
│         │                 │                 │          │
│         └─────────────────┴─────────────────┘          │
│                                                          │
└─────────────────────────────────────────────────────────┘
           │                 │                 │
       Port 8000         Port 3306         Port 6379
```

## Features

- **Multi-stage builds** for optimized production images
- **Nginx + PHP-FPM** for high performance
- **Supervisor** for process management (queue workers, scheduler)
- **Redis** for caching and queue management
- **MySQL 8.0** with optimized configuration
- **Health checks** for all services
- **Auto-restart** on failures
- **Production-ready** security settings

## Quick Start (5 minutes)

### 1. Prerequisites

- Docker Desktop installed (Windows/Mac) or Docker Engine (Linux)
- 2GB RAM available
- 10GB disk space

### 2. Setup

```bash
# Clone repository
git clone <your-repo-url>
cd brms-api-main

# Copy environment file
cp .env.production .env

# Edit configuration (required!)
# Update: APP_KEY, DB_PASSWORD, DB_ROOT_PASSWORD, MAIL_*, GOOGLE_DRIVE_*
nano .env
```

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

**Or manually:**
```bash
docker-compose up -d --build
docker-compose exec app php artisan migrate --force
docker-compose exec app php artisan storage:link
```

### 4. Access

- **Application:** http://localhost:8000
- **Health Check:** http://localhost:8000/api/health
- **PHPMyAdmin:** http://localhost:8080 (optional)

## Common Commands

### Using Make (Recommended)

```bash
make help          # Show all available commands
make up            # Start services
make down          # Stop services
make logs          # View logs
make shell         # Access app shell
make deploy        # Run migrations & optimization
make backup-all    # Backup database & files
```

### Using Docker Compose

```bash
# Start
docker-compose up -d

# Stop
docker-compose down

# View logs
docker-compose logs -f app

# Run artisan commands
docker-compose exec app php artisan migrate

# Access shell
docker-compose exec app sh

# Restart
docker-compose restart
```

## Development vs Production

### Development

```bash
# Start in development mode
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up -d

# Features:
# - Debug enabled
# - Code hot-reload
# - Detailed logging
```

### Production

```bash
# Start in production mode
docker-compose up -d

# Features:
# - Optimized images
# - OPcache enabled
# - Error logging only
# - Security hardened
```

## Service Management

### Start Services

```bash
docker-compose up -d
```

### Stop Services

```bash
docker-compose down
```

### Restart Services

```bash
docker-compose restart
```

### View Status

```bash
docker-compose ps
```

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f app
docker-compose logs -f mysql
docker-compose logs -f redis

# Laravel logs
docker-compose exec app tail -f storage/logs/laravel.log
```

## Database Management

### Run Migrations

```bash
docker-compose exec app php artisan migrate
```

### Backup Database

```bash
make backup-db
# Or manually:
docker-compose exec mysql mysqldump -u root -p brms_api > backup.sql
```

### Restore Database

```bash
make restore-db FILE=backup.sql
# Or manually:
docker-compose exec -T mysql mysql -u root -p < backup.sql
```

### Access MySQL

```bash
docker-compose exec mysql mysql -u root -p
```

### Use PHPMyAdmin

```bash
docker-compose --profile tools up -d phpmyadmin
# Visit: http://localhost:8080
```

## Cache & Optimization

### Clear All Caches

```bash
docker-compose exec app php artisan optimize:clear
```

### Optimize for Production

```bash
docker-compose exec app php artisan optimize
```

### Individual Cache Commands

```bash
# Config cache
docker-compose exec app php artisan config:cache

# Route cache
docker-compose exec app php artisan route:cache

# View cache
docker-compose exec app php artisan view:cache

# Clear specific cache
docker-compose exec app php artisan cache:clear
docker-compose exec app php artisan route:clear
docker-compose exec app php artisan view:clear
```

## Queue Management

### Monitor Queue Workers

```bash
# View queue logs
docker-compose exec app tail -f storage/logs/queue-worker.log

# Check worker processes
docker-compose exec app ps aux | grep queue
```

### Restart Queue Workers

```bash
docker-compose exec app supervisorctl restart laravel-queue-worker:*
```

### View Failed Jobs

```bash
docker-compose exec app php artisan queue:failed
```

### Retry Failed Jobs

```bash
docker-compose exec app php artisan queue:retry all
```

## Troubleshooting

### Services won't start

```bash
# Check logs
docker-compose logs

# Rebuild
docker-compose down
docker-compose up -d --build
```

### Permission denied errors

```bash
make permissions
# Or:
docker-compose exec app chown -R www-data:www-data /var/www/html/storage
docker-compose exec app chmod -R 775 /var/www/html/storage
```

### Database connection failed

```bash
# Check MySQL is running
docker-compose ps mysql

# Test connection
docker-compose exec app php artisan tinker
>>> DB::connection()->getPdo();
```

### Out of memory

```bash
# Edit docker/php/php.ini
memory_limit = 1G

# Rebuild
docker-compose up -d --build app
```

## Security Checklist

Before deploying to production:

- [ ] Set `APP_DEBUG=false`
- [ ] Set strong `APP_KEY`
- [ ] Use strong database passwords
- [ ] Configure firewall
- [ ] Enable HTTPS (use reverse proxy)
- [ ] Regular backups scheduled
- [ ] Update `.env` with production values
- [ ] Remove exposed ports for MySQL/Redis
- [ ] Enable Redis password
- [ ] Review file permissions

## Environment Variables

Key variables to configure in `.env`:

```bash
# Required
APP_KEY=base64:...                    # Generate with: php artisan key:generate
DB_PASSWORD=your_secure_password      # Strong password
DB_ROOT_PASSWORD=root_password        # Strong password

# Mail (for notifications)
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_USERNAME=your_email@gmail.com
MAIL_PASSWORD=your_app_password

# Google Drive
GOOGLE_DRIVE_CLIENT_ID=your_client_id
GOOGLE_DRIVE_CLIENT_SECRET=your_secret

# Optional
APP_PORT=8000                         # Application port
DB_PORT=3306                          # MySQL port
REDIS_PORT=6379                       # Redis port
PMA_PORT=8080                         # PHPMyAdmin port
```

## File Structure

```
.
├── docker/
│   ├── nginx/              # Nginx configuration
│   ├── php/                # PHP configuration
│   ├── mysql/              # MySQL configuration
│   └── supervisor/         # Supervisor configuration
├── Dockerfile              # Multi-stage Dockerfile
├── docker-compose.yml      # Production compose file
├── docker-compose.dev.yml  # Development overrides
├── .dockerignore          # Docker ignore rules
├── .env.production        # Environment template
├── deploy.sh              # Deployment script (Linux/Mac)
├── deploy.bat             # Deployment script (Windows)
├── Makefile               # Make commands
└── DOCKER_DEPLOYMENT.md   # Full deployment guide
```

## Resource Usage

Typical resource usage:

- **App Container:** 200-500 MB RAM
- **MySQL Container:** 500 MB - 1 GB RAM
- **Redis Container:** 50-100 MB RAM
- **Total Disk:** ~2-5 GB (excluding data)

## Performance Tuning

### OPcache

Edit `docker/php/opcache.ini`:
```ini
opcache.memory_consumption=512
opcache.max_accelerated_files=30000
```

### MySQL

Edit `docker/mysql/my.cnf`:
```ini
innodb_buffer_pool_size = 2G
max_connections = 500
```

### Queue Workers

Edit `docker/supervisor/supervisord.conf`:
```ini
numprocs=4  # Number of queue workers
```

## Backup Strategy

### Automated Backups

Create a cron job:

```bash
# Daily backup at 2 AM
0 2 * * * cd /path/to/project && make backup-all
```

### Manual Backup

```bash
# Full backup
make backup-all

# Database only
make backup-db

# Storage only
make backup-storage
```

## Updating

```bash
# Pull latest changes
git pull origin main

# Update and redeploy
make update

# Or manually:
docker-compose down
docker-compose up -d --build
docker-compose exec app php artisan migrate --force
docker-compose exec app php artisan optimize
```

## Getting Help

1. Check logs: `docker-compose logs -f`
2. Review [DOCKER_DEPLOYMENT.md](DOCKER_DEPLOYMENT.md) for detailed guide
3. Check health: `curl http://localhost:8000/api/health`
4. View service status: `docker-compose ps`

## Additional Resources

- [Full Deployment Guide](DOCKER_DEPLOYMENT.md)
- [Laravel Documentation](https://laravel.com/docs)
- [Docker Documentation](https://docs.docker.com)
- [Docker Compose Documentation](https://docs.docker.com/compose)

## License

MIT License
