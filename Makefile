# BRMS API - Makefile for Docker Management
# Usage: make [command]

.PHONY: help build up down restart logs shell clean deploy backup

# Default target
.DEFAULT_GOAL := help

# Colors for output
BLUE := \033[0;34m
GREEN := \033[0;32m
RED := \033[0;31m
NC := \033[0m # No Color

help: ## Show this help message
	@echo "$(BLUE)BRMS API - Docker Management$(NC)"
	@echo ""
	@echo "$(GREEN)Available commands:$(NC)"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(BLUE)%-15s$(NC) %s\n", $$1, $$2}'

build: ## Build Docker images
	@echo "$(GREEN)Building Docker images...$(NC)"
	docker-compose build --no-cache

up: ## Start all services
	@echo "$(GREEN)Starting services...$(NC)"
	docker-compose up -d
	@echo "$(GREEN)Services started!$(NC)"
	@echo "Application: http://localhost:8000"
	@echo "Health check: http://localhost:8000/api/health"

down: ## Stop all services
	@echo "$(RED)Stopping services...$(NC)"
	docker-compose down

restart: ## Restart all services
	@echo "$(GREEN)Restarting services...$(NC)"
	docker-compose restart

logs: ## View logs from all services
	docker-compose logs -f

logs-app: ## View application logs
	docker-compose logs -f app

logs-mysql: ## View MySQL logs
	docker-compose logs -f mysql

logs-redis: ## View Redis logs
	docker-compose logs -f redis

shell: ## Access application shell
	docker-compose exec app sh

mysql: ## Access MySQL shell
	docker-compose exec mysql mysql -u root -p

redis: ## Access Redis CLI
	docker-compose exec redis redis-cli

status: ## Show status of all services
	docker-compose ps

deploy: ## Deploy application (run migrations, cache, etc.)
	@echo "$(GREEN)Deploying application...$(NC)"
	docker-compose exec app php artisan migrate --force
	docker-compose exec app php artisan config:cache
	docker-compose exec app php artisan route:cache
	docker-compose exec app php artisan view:cache
	docker-compose exec app php artisan storage:link
	@echo "$(GREEN)Deployment complete!$(NC)"

optimize: ## Optimize application for production
	@echo "$(GREEN)Optimizing application...$(NC)"
	docker-compose exec app php artisan optimize
	@echo "$(GREEN)Optimization complete!$(NC)"

clear-cache: ## Clear all caches
	@echo "$(GREEN)Clearing caches...$(NC)"
	docker-compose exec app php artisan optimize:clear
	@echo "$(GREEN)Caches cleared!$(NC)"

migrate: ## Run database migrations
	docker-compose exec app php artisan migrate

migrate-fresh: ## Fresh migration (drops all tables)
	@echo "$(RED)WARNING: This will drop all tables!$(NC)"
	docker-compose exec app php artisan migrate:fresh --force

seed: ## Run database seeders
	docker-compose exec app php artisan db:seed

tinker: ## Run Laravel Tinker
	docker-compose exec app php artisan tinker

test: ## Run tests
	docker-compose exec app php artisan test

queue-work: ## Monitor queue workers
	docker-compose exec app php artisan queue:work

queue-failed: ## List failed queue jobs
	docker-compose exec app php artisan queue:failed

queue-retry: ## Retry all failed queue jobs
	docker-compose exec app php artisan queue:retry all

backup-db: ## Backup database
	@mkdir -p backups
	@echo "$(GREEN)Creating database backup...$(NC)"
	docker-compose exec -T mysql mysqldump -u root -p$${DB_ROOT_PASSWORD} --databases brms_api > backups/brms_api_$$(date +%Y%m%d_%H%M%S).sql
	@echo "$(GREEN)Database backup created!$(NC)"

backup-storage: ## Backup storage files
	@mkdir -p backups
	@echo "$(GREEN)Creating storage backup...$(NC)"
	tar -czf backups/storage_$$(date +%Y%m%d_%H%M%S).tar.gz storage/app/public/
	@echo "$(GREEN)Storage backup created!$(NC)"

backup-all: backup-db backup-storage ## Backup database and storage
	@echo "$(GREEN)Full backup complete!$(NC)"

restore-db: ## Restore database from backup (Usage: make restore-db FILE=backups/file.sql)
	@if [ -z "$(FILE)" ]; then \
		echo "$(RED)Error: Please specify FILE=path/to/backup.sql$(NC)"; \
		exit 1; \
	fi
	@echo "$(GREEN)Restoring database from $(FILE)...$(NC)"
	docker-compose exec -T mysql mysql -u root -p$${DB_ROOT_PASSWORD} < $(FILE)
	@echo "$(GREEN)Database restored!$(NC)"

permissions: ## Fix storage permissions
	@echo "$(GREEN)Fixing permissions...$(NC)"
	docker-compose exec app chown -R www-data:www-data /var/www/html/storage
	docker-compose exec app chmod -R 775 /var/www/html/storage
	docker-compose exec app chown -R www-data:www-data /var/www/html/bootstrap/cache
	docker-compose exec app chmod -R 775 /var/www/html/bootstrap/cache
	@echo "$(GREEN)Permissions fixed!$(NC)"

clean: ## Remove all containers, volumes, and images
	@echo "$(RED)WARNING: This will remove all containers, volumes, and images!$(NC)"
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		docker-compose down -v; \
		docker system prune -af; \
		echo "$(GREEN)Cleanup complete!$(NC)"; \
	fi

stats: ## Show container resource usage
	docker stats

dev: ## Start in development mode
	docker-compose -f docker-compose.yml -f docker-compose.dev.yml up -d

prod: ## Start in production mode
	docker-compose up -d

phpmyadmin: ## Start PHPMyAdmin
	docker-compose --profile tools up -d phpmyadmin
	@echo "$(GREEN)PHPMyAdmin started at http://localhost:8080$(NC)"

health: ## Check application health
	@curl -f http://localhost:8000/api/health || echo "$(RED)Health check failed!$(NC)"

update: ## Update application from git and rebuild
	@echo "$(GREEN)Updating application...$(NC)"
	git pull origin main
	docker-compose down
	docker-compose up -d --build
	$(MAKE) deploy
	@echo "$(GREEN)Update complete!$(NC)"
