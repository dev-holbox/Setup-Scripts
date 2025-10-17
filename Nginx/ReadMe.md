### Nginx Setup (`nginx-setup.sh`)
Automated Nginx installation and configuration with reverse proxy support for frontend and backend applications.

**Features:**
- Installs and configures Nginx
- Sets up reverse proxy for frontend (default: port 5173)
- Sets up reverse proxy for backend API (default: port 5000)
- Includes security headers
- Automatic service startup and enablement
- Configuration validation
- Colored output with error handling

**Usage:**
```bash
sudo bash nginx-setup.sh
```

## 🛠️ Prerequisites

- Ubuntu 20.04 LTS or higher
- Root or sudo access
- Internet connection for package installation

## 📖 Quick Start

1. **Clone the repository:**
```bash
git clone <your-repo-url>
cd server-setup-scripts
```

2. **Make scripts executable:**
```bash
chmod +x *.sh
```

3. **Run the desired setup script:**
```bash
sudo bash nginx-setup.sh
```

## 📝 Customization

Each script includes variables at the top that can be easily modified:

**Nginx Setup Variables:**
```bash
CONFIG_NAME="default-app"      # Configuration file name
FRONTEND_PORT=5173             # Frontend proxy port
BACKEND_PORT=5000              # Backend API port
```

For more detailed customization, edit the generated configuration files:
```bash
sudo nano /etc/nginx/sites-available/default-app
sudo nginx -t                  # Test configuration
sudo systemctl reload nginx    # Apply changes
```

## 🔍 Script Details

### Nginx Setup Script

**What it does:**
1. Updates system packages
2. Installs Nginx
3. Creates optimized configuration with reverse proxy
4. Sets up symbolic links
5. Removes default configuration
6. Tests and validates configuration
7. Starts and enables Nginx service

**Post-installation:**
- Configuration file: `/etc/nginx/sites-available/default-app`
- Logs: `/var/log/nginx/default-app_access.log` and `default-app_error.log`
- Service status: `sudo systemctl status nginx`


**Guidelines:**
1. Follow the existing script structure
2. Include error handling and validation
3. Add colored output for better UX
4. Document all configurable variables
5. Test on fresh Ubuntu instances
6. Update README with new script details

## 🐛 Troubleshooting

### Nginx Setup Issues

**Port already in use:**
```bash
sudo lsof -i :80
sudo systemctl stop <service-using-port>
```

**Configuration test fails:**
```bash
sudo nginx -t
# Check error messages and fix configuration
```

**Service won't start:**
```bash
sudo journalctl -u nginx -n 50
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

Holbox AI - Dev Joshi

## 🙏 Acknowledgments

- Built for teams who value automation and consistency
- Inspired by DevOps best practices
- Tested on Ubuntu 24.04 LTS and Ubuntu 22.04 LTS

---

**Note:** Always review scripts before running them with sudo privileges. Test in a safe environment first.