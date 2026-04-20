#!/usr/bin/env bash
# setup.sh — Bootstrap WordPress + Elementor locally
set -e

echo "🐳  Starting containers..."
docker compose up -d

echo "⏳  Waiting for WordPress to be ready..."
until docker compose run --rm wpcli wp core is-installed 2>/dev/null; do
  sleep 3
done

echo "🔧  Installing WordPress core..."
docker compose run --rm wpcli wp core install \
  --url="http://localhost:8080" \
  --title="My Local Site" \
  --admin_user="admin" \
  --admin_password="admin" \
  --admin_email="admin@local.dev" \
  --skip-email

echo "🔌  Installing & activating Elementor..."
docker compose run --rm wpcli wp plugin install elementor --activate

echo "🔌  Installing Hello Elementor theme (Elementor's official starter)..."
docker compose run --rm wpcli wp theme install hello-elementor --activate

echo "🎨  Activating your child theme..."
docker compose run --rm wpcli wp theme activate my-theme

echo "✅  Done!"
echo ""
echo "   WordPress  →  http://localhost:8080"
echo "   WP Admin   →  http://localhost:8080/wp-admin  (admin / admin)"
echo "   phpMyAdmin →  http://localhost:8081"
echo ""
echo "   Open VSCode: code wordpress-elementor.code-workspace"
