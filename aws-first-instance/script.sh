#!/bin/bash

set -e

sudo apt-get update -y

sudo apt-get install -y nginx

sudo systemctl enable --now nginx

echo "<h1>Deployed by Terraform</h1>" | sudo tee /var/www/html/index.nginx-debian.html

echo "Nginx deployment completed successfully!"