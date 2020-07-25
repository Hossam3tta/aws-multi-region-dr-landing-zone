# AWS Multi-Region Disaster Recovery Landing Zone

## Executive Summary

This project demonstrates an enterprise-grade AWS multi-region disaster recovery architecture designed to improve application availability, reduce downtime, and support business continuity for production workloads.

The architecture uses a primary AWS region for active production traffic and a secondary AWS region for disaster recovery readiness.

## Business Problem

Many organizations rely on a single cloud region for critical applications. This creates operational risk if a regional outage, infrastructure failure, or misconfiguration affects service availability.

This project addresses that problem by designing a resilient AWS landing zone with disaster recovery capabilities.

## Architecture Overview

The solution includes:

- Primary Region: `us-east-1`
- Secondary Region: `us-west-2`
- VPC in each region
- Public and private subnets
- Internet Gateway
- Application Load Balancer
- EC2 application tier
- Security groups
- S3 bucket design
- Disaster recovery runbook
- Security and cost documentation

## AWS Services Used

- Amazon VPC
- Amazon EC2
- Application Load Balancer
- Amazon S3
- Security Groups
- IAM concept
- Route Tables
- Internet Gateway
- CloudWatch concept
- CloudTrail concept
- Route 53 failover concept
- RDS cross-region replica concept

## Disaster Recovery Objectives

| Metric             | Target                                 |
| ------------------ | -------------------------------------- |
| RTO                | 2–5 minutes                            |
| RPO                | Less than 1 minute for replicated data |
| Downtime Reduction | Up to 85% compared to manual recovery  |
| Availability Goal  | Multi-region resilient architecture    |

## Repository Structure

```text
aws-multi-region-dr-landing-zone/
├── terraform/
│   ├── modules/
│   │   ├── vpc/
│   │   ├── security/
│   │   ├── ec2/
│   │   ├── alb/
│   │   └── s3/
│   ├── primary-region/
│   └── secondary-region/
├── docs/
├── diagrams/
└── README.md
```

## Architecture Diagram

![Architecture](diagrams/aws-multi-region-dr-architecture.png.jpeg)
