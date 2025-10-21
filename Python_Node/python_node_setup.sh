#!/bin/bash

#######################################################
# Development Tools Setup Script for Ubuntu
# Description: Automated installation of Python 3.13, Node.js, npm, Git, and essential dev tools
# Usage: sudo bash dev-tools-setup.sh
#######################################################

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration variables
PYTHON_VERSION="3.13"
NODE_MAJOR="22"  # Node.js 22.x LTS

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

print_message "Starting Development Tools setup..."

# Step 1: Update package list
print_message "Updating package list..."
apt update -y

# Step 2: Install essential build tools and dependencies
print_message "Installing essential build tools..."
apt install -y software-properties-common build-essential curl wget git apt-transport-https ca-certificates gnupg lsb-release

# Step 3: Install Python 3.13
print_message "Adding deadsnakes PPA for Python ${PYTHON_VERSION}..."
add-apt-repository ppa:deadsnakes/ppa -y
apt update -y

print_message "Installing Python ${PYTHON_VERSION}..."
apt install -y python${PYTHON_VERSION} python${PYTHON_VERSION}-venv python${PYTHON_VERSION}-dev

# Set Python 3.13 as default python3
print_message "Setting Python ${PYTHON_VERSION} as default..."
update-alternatives --install /usr/bin/python3 python3 /usr/bin/python${PYTHON_VERSION} 1
update-alternatives --set python3 /usr/bin/python${PYTHON_VERSION}

# Verify Python installation
if command -v python3 &> /dev/null; then
    PYTHON_INSTALLED_VERSION=$(python3 --version)
    print_message "Python installed: ${PYTHON_INSTALLED_VERSION}"
else
    print_error "Python installation failed"
    exit 1
fi

# Step 4: Install pip (latest version)
print_message "Installing pip (latest version)..."
curl -sS https://bootstrap.pypa.io/get-pip.py | python3

# Verify pip installation
if command -v pip3 &> /dev/null; then
    PIP_VERSION=$(pip3 --version)
    print_message "pip installed: ${PIP_VERSION}"
else
    print_error "pip installation failed"
    exit 1
fi

# Step 5: Install Node.js and npm (latest LTS)
print_message "Adding NodeSource repository for Node.js ${NODE_MAJOR}.x..."
mkdir -p /etc/apt/keyrings
curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key | gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg
echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_${NODE_MAJOR}.x nodistro main" | tee /etc/apt/sources.list.d/nodesource.list

apt update -y
print_message "Installing Node.js and npm..."
apt install -y nodejs

# Verify Node.js installation
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    print_message "Node.js installed: ${NODE_VERSION}"
else
    print_error "Node.js installation failed"
    exit 1
fi

# Verify npm installation
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm --version)
    print_message "npm installed: ${NPM_VERSION}"
else
    print_error "npm installation failed"
    exit 1
fi

# Step 6: Update npm to latest version
print_message "Updating npm to latest version..."
npm install -g npm@latest

# Step 7: Verify Git installation
if command -v git &> /dev/null; then
    GIT_VERSION=$(git --version)
    print_message "Git installed: ${GIT_VERSION}"
else
    print_error "Git installation failed"
    exit 1
fi

# Step 8: Install additional useful development tools
print_message "Installing additional development tools..."
apt install -y vim nano htop tree zip unzip jq

# Step 9: Display installed versions
print_message "Setup complete!"
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Development Tools Setup Completed!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Installed versions:"
echo "  - Python: $(python3 --version)"
echo "  - pip: $(pip3 --version | cut -d' ' -f1-2)"
echo "  - Node.js: $(node --version)"
echo "  - npm: $(npm --version)"
echo "  - Git: $(git --version)"
echo ""
print_warning "Next steps:"
echo "1. Configure Git:"
echo "   git config --global user.name \"Your Name\""
echo "   git config --global user.email \"your.email@example.com\""
echo ""
echo "2. Create Python virtual environment:"
echo "   python3 -m venv myenv"
echo "   source myenv/bin/activate"
echo ""
echo "3. Install global npm packages (optional):"
echo "   npm install -g pm2 yarn pnpm"
echo ""
print_message "All development tools are ready to use!"