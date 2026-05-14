#!/bin/bash
set -e

echo "--- Phase 0: Installing Lab Prerequisites in WSL ---"

# 1. Install AWS CLI v2
if ! command -v aws &> /dev/null; then
    echo "[*] Installing AWS CLI v2..."
    
    # Wait for apt lock if it exists
    echo "[*] Waiting for apt lock (unattended-upgrades might be running)..."
    while sudo fuser /var/lib/dpkg/lock-frontend >/dev/null 2>&1; do sleep 5; echo "...still waiting for apt lock..."; done
    
    curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
    sudo apt-get update && sudo apt-get install -y unzip
    unzip awscliv2.zip
    sudo ./aws/install
    rm -rf awscliv2.zip aws/
else
    echo "[✔] AWS CLI already installed: $(aws --version)"
fi

# 2. Install kubectl
if ! command -v kubectl &> /dev/null; then
    echo "[*] Installing kubectl..."
    
    # Wait for apt lock if it exists
    echo "[*] Waiting for apt lock..."
    while sudo fuser /var/lib/dpkg/lock-frontend >/dev/null 2>&1; do sleep 5; done
    
    curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
    sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
    rm kubectl
else
    echo "[✔] kubectl already installed: $(kubectl version --client --short)"
fi

# 3. Configure AWS CLI profile for Floci
echo "[*] Configuring 'floci' profile..."
aws configure set aws_access_key_id test --profile floci
aws configure set aws_secret_access_key test --profile floci
aws configure set region us-east-1 --profile floci

echo "--- Phase 0 Setup Complete ---"
