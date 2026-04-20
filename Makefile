# Makefile — WordPress + Elementor local dev shortcuts

.PHONY: up down logs shell cli reset

up:          ## Start all containers
	docker compose up -d

down:        ## Stop all containers
	docker compose down

logs:        ## Tail WordPress logs
	docker compose logs -f wordpress

shell:       ## Open a bash shell inside WordPress container
	docker compose exec wordpress bash

cli:         ## Run WP-CLI command  →  make cli CMD="wp plugin list"
	docker compose run --rm wpcli $(CMD)

reset:       ## ⚠️  Destroy everything and start fresh
	docker compose down -v
	docker compose up -d

flush:       ## Flush WP object cache + rewrite rules
	docker compose run --rm wpcli wp cache flush
	docker compose run --rm wpcli wp rewrite flush

install-plugin:  ## Install a plugin  →  make install-plugin PLUGIN=woocommerce
	docker compose run --rm wpcli wp plugin install $(PLUGIN) --activate
