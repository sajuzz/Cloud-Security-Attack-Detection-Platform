# Cloud Security Lab: Phase 0 (Foundation)

This laboratory is designed to teach Cloud Security through a "Defense by Offense" approach. We use **Floci** to emulate AWS and **Kubernetes** as our primary orchestration layer.

## Architecture
- **Host**: Windows 11 / WSL2
- **Cloud Provider**: Floci (Local AWS Emulator)
- **Container Runtime**: Docker
- **Cluster**: EKS (Simulated via Floci + k3s)

## Setup Instructions

### 1. Prerequisite: Docker Desktop
Ensure Docker Desktop is running on your Windows machine. If it is already running, please restart it.

### 2. WSL Environment Setup
Open your WSL terminal (e.g., Ubuntu) and run:
```bash
cd "/mnt/c/Users/SJ/Desktop/projects/cloud security"
chmod +x setup_wsl.sh
./setup_wsl.sh
```
This script installs the **AWS CLI v2** and **kubectl**, and configures the `floci` profile.

### 3. Launching the Lab
Once the WSL setup is complete, run:
```bash
docker-compose up -d
```

### 4. Verification
Verify connectivity to the "local cloud":
```bash
aws s3 ls --profile floci --endpoint-url http://localhost:4566
```

---

## Phase 0 Mental Model
We are setting up the "Physics of the World". 
- In this world, `localhost:4566` is the endpoint for all AWS services.
- We don't need real credit cards or accounts.
- We are using **Floci** instead of LocalStack because it is native, faster, and follows the latest MIT standards.
