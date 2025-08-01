#!/bin/bash
# Self-bootstrapping Arch i3 setup script
# Usage: curl -sSL https://raw.githubusercontent.com/bugfibs/arch-bootstrap/main/bootstrap.sh | bash

set -e

echo "Starting Arch Linux i3 Desktop Bootstrap..."

# Install essential packages
echo "Installing Ansible and dependencies..."
sudo pacman -Syu --noconfirm
sudo pacman -S --noconfirm ansible git openssh

# Clone the setup repository
echo "Cloning setup repository..."
cd /tmp
git clone https://github.com/bugfibs/arch-bootstrap.git
cd arch-bootstrap

# Create local inventory for localhost
echo "Creating local inventory..."
cat > inventory.yml << EOF
all:
  hosts:
    localhost:
      ansible_connection: local
      ansible_user: $(whoami)
EOF

# Run the playbook locally
echo "Running Ansible playbook..."
ansible-playbook -i inventory.yml production-i3-setup.yml --ask-become-pass

echo "Setup complete! Please reboot and select i3 session."
echo "Check ~/SETUP_COMPLETE.txt for details."
