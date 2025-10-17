#!/bin/bash

#######################################################
# Nginx Setup Script for Ubuntu
# Description: Automated Nginx installation and configuration
# Usage: sudo bash nginx-setup.sh
#######################################################

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration variables
CONFIG_NAME="default-app"
FRONTEND_PORT=5173
BACKEND_PORT=5000

# Function to print colored messages
print_message() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Check if script is run as root
if [ "$EUID" -ne 0 ]; then 
    print_error "Please run this script with sudo or as root"
    exit 1
fi

print_message "Starting Nginx setup..."

# Step 1: Update package list
print_message "Updating package list..."
apt update -y

# Step 2: Install Nginx
print_message "Installing Nginx..."
apt install nginx -y

# Step 3: Start and enable Nginx
print_message "Starting Nginx service..."
systemctl start nginx
systemctl enable nginx

# Step 4: Check Nginx status
print_message "Checking Nginx status..."
if systemctl is-active --quiet nginx; then
    print_message "Nginx is running successfully"
else
    print_error "Nginx failed to start"
    exit 1
fi

# Step 5: Create nginx configuration file
print_message "Creating Nginx configuration file..."
CONFIG_FILE="/etc/nginx/sites-available/${CONFIG_NAME}"

cat > "$CONFIG_FILE" << 'EOF'
server {
    listen 80;
    listen [::]:80;
    server_name _;

    # Frontend (React/Vite/Vue/Angular)
    location / {
        proxy_pass http://localhost:5173;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    # Backend API
    location /api/ {
        proxy_pass http://localhost:5000/;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;

    # Logging
    access_log /var/log/nginx/${CONFIG_NAME}_access.log;
    error_log /var/log/nginx/${CONFIG_NAME}_error.log;
}
EOF

print_message "Configuration file created at: $CONFIG_FILE"

# Step 6: Create symbolic link
print_message "Creating symbolic link..."
ENABLED_LINK="/etc/nginx/sites-enabled/${CONFIG_NAME}"

# Remove existing link if it exists
if [ -L "$ENABLED_LINK" ]; then
    print_warning "Removing existing symbolic link..."
    rm "$ENABLED_LINK"
fi

ln -s "$CONFIG_FILE" "$ENABLED_LINK"
print_message "Symbolic link created"

# Step 7: Remove default nginx config if needed
if [ -L "/etc/nginx/sites-enabled/default" ]; then
    print_warning "Removing default Nginx configuration..."
    rm /etc/nginx/sites-enabled/default
fi

# Step 8: Test Nginx configuration
print_message "Testing Nginx configuration..."
if nginx -t; then
    print_message "Nginx configuration test passed"
else
    print_error "Nginx configuration test failed"
    exit 1
fi

# Step 9: Reload Nginx
print_message "Reloading Nginx..."
systemctl reload nginx

# Step 10: Display status
print_message "Setup complete!"
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}     Nginx Setup Completed!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Nginx Status:"
systemctl status nginx --no-pager | head -n 3
echo ""
echo "Configuration file: $CONFIG_FILE"
echo "Enabled site: $ENABLED_LINK"
echo ""
print_warning "Next steps:"
echo "1. Edit the configuration file: sudo nano $CONFIG_FILE"
echo "2. Uncomment and customize the proxy settings as needed"
echo "3. Test configuration: sudo nginx -t"
echo "4. Reload Nginx: sudo systemctl reload nginx"
echo ""
print_message "You can access your server at: http://$(hostname -I | awk '{print $1}')"