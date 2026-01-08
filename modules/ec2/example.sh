#!/bin/bash
# Update the package list
apt-get update -y

# Install Apache
apt-get install -y apache2

# Enable Apache to start on boot
systemctl enable apache2

# Start Apache
systemctl start apache2

# Add a simple webpage
echo "Hello from Terraform ASG Ubuntu instance" > /var/www/html/index.html