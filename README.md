# WordPress + Elementor — Local Docker Dev Environment

## Prerequisites
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [VSCode](https://code.visualstudio.com/)

---

## Quick Start

```bash
# 1. Make the setup script executable
chmod +x setup.sh

# 2. Run it — pulls images, starts containers, installs WP + Elementor
./setup.sh

# 3. Open the workspace in VSCode
code wordpress-elementor.code-workspace
```

| Service     | URL                          | Credentials          |
|-------------|------------------------------|----------------------|
| WordPress   | http://localhost:8080        | —                    |
| WP Admin    | http://localhost:8080/wp-admin | admin / admin      |
| phpMyAdmin  | http://localhost:8081        | wordpress / wordpress|

---

## Project Layout

```
.
├── docker-compose.yml          # All services
├── config/
│   └── php.ini                 # PHP overrides (memory, upload size, debug)
├── themes/
│   └── my-theme/               # ← Edit your theme here (live-mounted)
│       ├── style.css
│       └── functions.php
├── plugins/                    # ← Drop custom plugins here (live-mounted)
├── Makefile                    # Handy shortcuts
├── setup.sh                    # One-time bootstrap
└── wordpress-elementor.code-workspace
```

---

## Daily Workflow

```bash
make up          # Start containers
make down        # Stop containers
make logs        # Watch WP logs
make shell       # Bash inside WP container
make flush       # Clear WP cache

# Run any WP-CLI command
make cli CMD="wp plugin list"
make cli CMD="wp user list"
make install-plugin PLUGIN=woocommerce
```

---

## VSCode Setup

1. Open `wordpress-elementor.code-workspace`
2. Install recommended extensions when prompted (PHP Intelephense, PHP Debug, Docker, etc.)
3. Your theme at `themes/my-theme/` is **live-mounted** — save a file and it's instantly live in the browser.

### Xdebug (optional)

Add Xdebug to the WordPress container by appending to `docker-compose.yml`:

```yaml
  wordpress:
    environment:
      XDEBUG_MODE: debug
      XDEBUG_CONFIG: "client_host=host.docker.internal client_port=9003 start_with_request=yes"
    # then rebuild: docker compose up -d --build
```

Then press **F5** in VSCode with "Listen for Xdebug" selected.

---

## Installing Elementor Pro

Upload the `.zip` via WP Admin → Plugins → Add New → Upload, or:

```bash
# Copy the zip into the container first
docker cp elementor-pro.zip wp_site:/tmp/
make cli CMD="wp plugin install /tmp/elementor-pro.zip --activate"
```

---

## Reset Everything

```bash
make reset   # Destroys volumes — fresh install
./setup.sh   # Re-run bootstrap
```
