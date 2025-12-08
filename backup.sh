#!/bin/bash

# BRMS API Backup Script
# Automated backup of database and storage files

set -e

# Configuration
BACKUP_DIR="./backups"
DATE=$(date +%Y%m%d_%H%M%S)
DB_NAME="brms_api"

# Load environment variables
if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
fi

# Create backup directory
mkdir -p $BACKUP_DIR

echo "=========================================="
echo "BRMS API - Backup Script"
echo "=========================================="
echo "Date: $(date)"
echo "Backup directory: $BACKUP_DIR"
echo ""

# Backup database
echo "Backing up database..."
docker-compose exec -T mysql mysqldump \
    -u root -p${DB_ROOT_PASSWORD:-root_password} \
    --databases $DB_NAME \
    --routines --triggers --events \
    --single-transaction \
    --quick \
    --lock-tables=false \
    > $BACKUP_DIR/${DB_NAME}_${DATE}.sql

if [ $? -eq 0 ]; then
    echo "✓ Database backup created: ${DB_NAME}_${DATE}.sql"
    DB_SIZE=$(du -h $BACKUP_DIR/${DB_NAME}_${DATE}.sql | cut -f1)
    echo "  Size: $DB_SIZE"
else
    echo "✗ Database backup failed!"
    exit 1
fi

echo ""

# Backup storage files
echo "Backing up storage files..."
tar -czf $BACKUP_DIR/storage_${DATE}.tar.gz \
    storage/app/public/uploads \
    storage/app/public/profiles \
    storage/app/backups \
    2>/dev/null || true

if [ $? -eq 0 ]; then
    echo "✓ Storage backup created: storage_${DATE}.tar.gz"
    STORAGE_SIZE=$(du -h $BACKUP_DIR/storage_${DATE}.tar.gz | cut -f1)
    echo "  Size: $STORAGE_SIZE"
else
    echo "✗ Storage backup failed!"
    exit 1
fi

echo ""
echo "=========================================="
echo "Backup completed successfully!"
echo "=========================================="
echo ""
echo "Backup files:"
echo "  - $BACKUP_DIR/${DB_NAME}_${DATE}.sql"
echo "  - $BACKUP_DIR/storage_${DATE}.tar.gz"
echo ""

# Optional: Remove backups older than 30 days
echo "Cleaning up old backups (older than 30 days)..."
find $BACKUP_DIR -type f -name "*.sql" -mtime +30 -delete 2>/dev/null || true
find $BACKUP_DIR -type f -name "*.tar.gz" -mtime +30 -delete 2>/dev/null || true

echo "✓ Cleanup complete"
echo ""
echo "To restore database: docker-compose exec -T mysql mysql -u root -p < $BACKUP_DIR/${DB_NAME}_${DATE}.sql"
echo "To restore storage: tar -xzf $BACKUP_DIR/storage_${DATE}.tar.gz"
echo "=========================================="
