# Cost Optimization

## Cost-Aware Design

This architecture is designed as a professional demonstration and can be adjusted to reduce cloud spend.

## Cost Control Recommendations

- Use small EC2 instance types for demos.
- Avoid running NAT Gateways unless required.
- Use Terraform destroy after testing.
- Use S3 lifecycle policies.
- Use reserved capacity only for production workloads.
- Use CloudWatch billing alerts.

## Demo Mode

For portfolio purposes, this repository can be presented without applying Terraform.

Recommended approach:

```bash
terraform init
terraform validate
terraform plan
```
