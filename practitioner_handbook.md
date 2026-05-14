# The Cloud Security Lab: Practitioner's Handbook

This lab is your personal "Cyber Range." You can use it to practice for **AWS Certified Cloud Practitioner**, **Associate**, or **Security Specialty** exams.

## 1. How to Run (Daily Workflow)

1. **Start the Infrastructure**:
   ```bash
   # Run in this directory
   docker-compose up -d
   ```
2. **Start the SIEM**: Make sure your AeriSeg backend is running to receive logs.
3. **Execute the Scenario**:
   ```bash
   # Create the vulnerable environment
   ./phase_1_iam.sh
   ```
4. **Perform the Attack**: Use the `attacker` profile you created in Phase 2.

---

## 2. Where to Modify (Guidance for Roles)

### To Practice: Cloud Associate (Building & Management)
Modify **`phase_1_iam.sh`**.
- Instead of attaching a policy to a user, try creating an **IAM Group**, attaching the policy to the group, and adding the user to the group.
- **Challenge**: Try to implement "MFA" (Multi-Factor Authentication) logic in an IAM policy.

### To Practice: Security Specialty (Detection & Incident Response)
Modify the **AeriSeg SIEM** files:
- **Parser**: `c:/Users/SJ/Desktop/projects/siem/backend/app/parsers/cloud_parser.py`. Add logic to detect "Massive Data Download."
- **Detection**: Write a new rule in the SIEM to alert if the same user accesses more than 10 files in 1 minute.

### To Practice: Cloud Pentesting (Offense)
Modify your **CLI Commands**.
- Use `aws s3api get-bucket-policy` to find hidden configurations.
- Use `aws iam list-attached-user-policies` to map out the permissions of a compromised account.

---

## 3. The Golden Rule
**If you break something:**
```bash
docker-compose down -v  # Wipes everything including data
docker-compose up -d     # Starts fresh
```
The power of this lab is that you can't "break" it permanently!

**Happy Learning!**
