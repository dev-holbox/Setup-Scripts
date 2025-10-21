### Development Tools Setup (`dev-tools-setup.sh`)
Automated installation of Python 3.13, Node.js (latest LTS), npm, Git, and essential development tools for Ubuntu servers.

**Features:**
- Installs Python 3.13 with pip (latest version)
- Installs Node.js 22.x LTS with npm (latest version)
- Installs Git and essential build tools
- Sets Python 3.13 as default python3
- Updates npm to the latest version
- Installs additional dev utilities (vim, nano, htop, tree, jq, etc.)
- Automatic verification of all installations
- Colored output with error handling

**Usage:**
```bash
sudo bash dev-tools-setup.sh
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
sudo bash dev-tools-setup.sh
```

## 📝 Customization

Each script includes variables at the top that can be easily modified:

**Development Tools Setup Variables:**
```bash
PYTHON_VERSION="3.13"          # Python version to install
NODE_MAJOR="22"                # Node.js major version (LTS)
```

## 🔍 Script Details

### Development Tools Setup Script

**What it does:**
1. Updates system packages
2. Installs essential build tools (build-essential, curl, wget, etc.)
3. Adds deadsnakes PPA and installs Python 3.13
4. Sets Python 3.13 as default python3
5. Installs pip (latest version)
6. Adds NodeSource repository and installs Node.js 22.x LTS
7. Installs npm and updates it to latest version
8. Verifies Git installation
9. Installs additional development utilities

**Post-installation:**
- Python: `/usr/bin/python3` (version 3.13)
- pip: Available via `pip3` command
- Node.js: Available via `node` command
- npm: Available via `npm` command
- Git: Available via `git` command

**Additional tools installed:**
- vim, nano (text editors)
- htop (system monitor)
- tree (directory structure viewer)
- zip, unzip (compression utilities)
- jq (JSON processor)

## 🐛 Troubleshooting

### Development Tools Setup Issues

**Python version conflict:**
```bash
python3 --version  # Check installed version
update-alternatives --config python3  # Switch between versions
```

**pip not found:**
```bash
python3 -m pip --version  # Use module syntax
curl -sS https://bootstrap.pypa.io/get-pip.py | python3  # Reinstall pip
```

**Node.js/npm issues:**
```bash
node --version  # Check Node.js version
npm --version  # Check npm version
npm cache clean --force  # Clear npm cache
```

**Permission errors with npm:**
```bash
# Configure npm to use a different directory
mkdir ~/.npm-global
npm config set prefix '~/.npm-global'
echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.bashrc
source ~/.bashrc
```

**Git configuration:**
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git config --list  # Verify configuration
```

## 💡 Post-Installation Tips

**Create Python virtual environment:**
```bash
python3 -m venv myproject-env
source myproject-env/bin/activate
pip install -r requirements.txt
```

**Install popular global npm packages:**
```bash
npm install -g pm2          # Process manager
npm install -g yarn         # Alternative package manager
npm install -g pnpm         # Fast package manager
npm install -g nodemon      # Auto-restart for Node.js apps
npm install -g typescript   # TypeScript compiler
```

**Upgrade pip packages:**
```bash
pip3 install --upgrade pip setuptools wheel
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