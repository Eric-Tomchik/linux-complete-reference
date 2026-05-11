#!/usr/bin/env bash
# nginx-setup.sh — Install and configure Nginx with a basic site
# Chapter 55: Web Servers
set -euo pipefail

DOMAIN="${1:-localhost}"
WEBROOT="/var/www/$DOMAIN"

echo "=== Nginx Setup ==="
echo "Domain: $DOMAIN"
echo ""

if ! command -v nginx &>/dev/null; then
    echo "Installing nginx..."
    sudo apt update && sudo apt install -y nginx
fi

echo "Creating site configuration..."
sudo mkdir -p "$WEBROOT"
sudo tee "$WEBROOT/index.html" > /dev/null << EOF
<!DOCTYPE html>
<html>
<head><title>Welcome to $DOMAIN</title></head>
<body>
<h1>$DOMAIN is working!</h1>
<p>Served by Nginx on $(hostname)</p>
</body>
</html>
EOF

sudo tee "/etc/nginx/sites-available/$DOMAIN" > /dev/null << EOF
server {
    listen 80;
    server_name $DOMAIN;
    root $WEBROOT;
    index index.html;

    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;

    # Logging
    access_log /var/log/nginx/${DOMAIN}_access.log;
    error_log /var/log/nginx/${DOMAIN}_error.log;

    location / {
        try_files \$uri \$uri/ =404;
    }

    # Cache static assets
    location ~* \.(css|js|jpg|jpeg|png|gif|ico|svg|woff2?)$ {
        expires 30d;
        add_header Cache-Control "public, immutable";
    }
}
EOF

sudo ln -sf "/etc/nginx/sites-available/$DOMAIN" "/etc/nginx/sites-enabled/"
sudo nginx -t && sudo systemctl reload nginx

echo ""
echo "✓ Site available at http://$DOMAIN"
