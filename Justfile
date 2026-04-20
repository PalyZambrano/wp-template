default:
    just --list

dev:
    docker compose up -d

stop:
    docker compose down

reset:
    docker volume rm wp-elementor_db_data wp-elementor_wp_data
