#!/bin/bash
apt-get update
apt-get install -y nginx openssl

# Створюємо кастомну HTML сторінку
echo "<h1>Welcome to Nginx! Deployed via Terraform.</h1>" > /var/www/html/index.html

# Генеруємо самопідписаний сертифікат для TLS
mkdir -p /etc/nginx/ssl
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout /etc/nginx/ssl/nginx-selfsigned.key \
  -out /etc/nginx/ssl/nginx-selfsigned.crt \
  -subj "/C=UA/ST=Lviv/L=Lviv/O=IT/OU=Student/CN=localhost"

# Налаштовуємо Nginx для роботи з HTTP та HTTPS
cat > /etc/nginx/sites-available/default <<'EON'
server {
    listen 80 default_server;
    listen [::]:80 default_server;
    listen 443 ssl default_server;
    listen [::]:443 ssl default_server;

    ssl_certificate /etc/nginx/ssl/nginx-selfsigned.crt;
    ssl_certificate_key /etc/nginx/ssl/nginx-selfsigned.key;

    root /var/www/html;
    index index.html index.htm;

    server_name _;

    location / {
        try_files $uri $uri/ =404;
    }
}
EON

systemctl restart nginx