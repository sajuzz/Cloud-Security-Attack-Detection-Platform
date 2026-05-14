#!/bin/bash
set -e

# Configuration
PROFILE="floci"
ENDPOINT="http://localhost:4566"
ALIAS_NAME="floci-lab"

echo "--- Phase 1: Identity & Access (IAM) Setup ---"

# 1. Create a Target S3 Bucket
BUCKET_NAME="company-secrets-$(date +%s)"
echo "[*] Creating sensitive bucket: $BUCKET_NAME..."
aws s3 mb "s3://$BUCKET_NAME" --profile $PROFILE --endpoint-url $ENDPOINT

# 2. Add some "Secret" data
echo "CONFIDENTIAL: Internal IP list 10.0.0.1, 10.0.0.2" > secrets.txt
aws s3 cp secrets.txt "s3://$BUCKET_NAME/secrets.txt" --profile $PROFILE --endpoint-url $ENDPOINT
rm secrets.txt

# 3. Create an IAM User (The Target)
USER_NAME="dev-analyst"
echo "[*] Creating IAM user: $USER_NAME..."
aws iam create-user --user-name $USER_NAME --profile $PROFILE --endpoint-url $ENDPOINT

# 4. Attach S3 Full Access to the user (Over-privileged!)
echo "[*] Attaching AdministratorAccess-like policy to user (This is our flaw)..."
aws iam attach-user-policy --user-name $USER_NAME --policy-arn arn:aws:iam::aws:policy/AmazonS3FullAccess --profile $PROFILE --endpoint-url $ENDPOINT

# 5. Create Access Keys (The Credentials we will 'leak')
echo "[*] Generating Access Keys for $USER_NAME..."
KEYS=$(aws iam create-access-key --user-name $USER_NAME --profile $PROFILE --endpoint-url $ENDPOINT)

ACCESS_KEY=$(echo $KEYS | jq -r '.AccessKey.AccessKeyId')
SECRET_KEY=$(echo $KEYS | jq -r '.AccessKey.SecretAccessKey')

# 6. Store the 'Leaked' keys in a local file for the next step
echo "--- LEAKED CREDENTIALS ---"
echo "AccessKeyId: $ACCESS_KEY"
echo "SecretAccessKey: $SECRET_KEY"
echo "--------------------------"

echo "[✔] Phase 1 Setup Complete."
echo "Save these keys! In the next step, we will use them to 'attack' the environment."
