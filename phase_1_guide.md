# Phase 1: Identity & Access (IAM)

Welcome to the first active phase of the lab. Now that the "physics" (Floci) are set up, we are going to build our first resources and then break into them.

## 1. The Scenario
You are a Cloud Security Engineer at a growing startup. 
- You've created a bucket called `company-secrets`.
- You've created a user `dev-analyst` to manage it.
- **The Mistake**: You gave them `FullAccess` to all S3 buckets instead of just the one they need.

## 2. Setting the Stage
Run the setup script in WSL:
```bash
chmod +x phase_1_iam.sh
./phase_1_iam.sh
```
This script will output an **Access Key ID** and a **Secret Access Key**. 

**IMPORTANT**: Copy these keys. They represent the "stolen credentials" for our first attack.

---

## 3. The Mental Model: Principal vs. Policy
- **Principal (Who)**: `arn:aws:iam::000000000000:user/dev-analyst`
- **Policy (What)**: `AmazonS3FullAccess`
- **Effect**: If an attacker gets the keys for this principal, they can see *every* secret in *every* bucket.

## 4. Understanding-First Questions
- Why is it dangerous to use `FullAccess` even for a trusted employee?
- How would you know if someone used these keys from an unusual location (e.g., a different country)?

**Proceed once you have the keys from the script!**
