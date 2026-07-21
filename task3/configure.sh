#!/bin/bash
set -euo pipefail

apt-get update
apt-get install -y nginx openssl wget

wget -O /var/www/html/index.html https://raw.githubusercontent.com/ZabeidaNazar/devops-terraform/refs/heads/main/task3/index.html

mkdir -p /etc/nginx/ssl
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout /etc/nginx/ssl/nginx.key \
  -out /etc/nginx/ssl/nginx.crt \
  -subj "/C=UA/CN=localhost"

wget -O /etc/nginx/nginx.conf https://raw.githubusercontent.com/ZabeidaNazar/devops-terraform/refs/heads/main/task3/nginx/nginx.conf

nginx -t

systemctl enable nginx

systemctl restart nginx