# Security Control

## Network Security

- Public subnets are used only for internet-facing load balancers.
- Application workloads are placed in private subnets.
- Security groups restrict inbound and outbound traffic.
- Administrative access should use SSM Session Manager instead of public SSH.

## IAM Security

Recommended IAM practices:

- Least privilege access
- Separate deployment roles
- MFA for administrative users
- No long-term access keys in code
- Use remote state with secure backend

## Data Protection

Recommended controls:

- S3 encryption
- S3 block public access
- Versioning enabled
- Cross-region replication for critical data
- Backup lifecycle policies

## Monitoring

Recommended monitoring services:

- CloudWatch metrics and alarms
- CloudTrail audit logging
- GuardDuty threat detection
- AWS Config compliance monitoring

## Compliance Value

This design supports:

- Business continuity
- Disaster recovery readiness
- Security-by-design
- Infrastructure repeatability
- Auditability
