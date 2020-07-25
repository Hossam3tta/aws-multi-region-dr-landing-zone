# Architecture Documentation

## Overview

This project implements a multi-region AWS landing zone designed for disaster recovery and high availability. The architecture follows a primary-secondary model, where the primary region handles production traffic and the secondary region is prepared for failover in case of an outage.

The system is built using Infrastructure as Code (Terraform), ensuring repeatability, scalability, and consistency across regions.

---

## Architecture Design

The architecture is divided into two AWS regions:

- Primary Region: us-east-1
- Secondary Region: us-west-2

Each region contains an identical infrastructure stack to support seamless failover.

---

## Network Architecture

### Primary Region (us-east-1)

- VPC CIDR: 10.10.0.0/16
- Public Subnet 1: 10.10.1.0/24
- Public Subnet 2: 10.10.2.0/24
- Private Subnet 1: 10.10.11.0/24
- Private Subnet 2: 10.10.12.0/24

### Secondary Region (us-west-2)

- VPC CIDR: 10.20.0.0/16
- Public Subnet 1: 10.20.1.0/24
- Public Subnet 2: 10.20.2.0/24
- Private Subnet 1: 10.20.11.0/24
- Private Subnet 2: 10.20.12.0/24

---

## Core Components

### 1. Networking Layer

- Virtual Private Cloud (VPC)
- Public and Private Subnets
- Internet Gateway
- Route Tables

### 2. Compute Layer

- EC2 instances deployed in private subnets
- Instances serve application traffic

### 3. Load Balancing Layer

- Application Load Balancer (ALB)
- Distributes traffic across EC2 instances
- Health checks ensure instance availability

### 4. Storage Layer

- Amazon S3 bucket for application data
- Versioning enabled
- Public access blocked

### 5. Security Layer

- Security Groups controlling inbound/outbound traffic
- Separation between public and private layers
- Principle of least privilege (recommended IAM design)

---

## Traffic Flow

1. Users access the application through DNS.
2. Traffic is routed to the Application Load Balancer in the primary region.
3. The load balancer forwards requests to EC2 instances in private subnets.
4. Application data is stored in S3.
5. Monitoring services track system health and performance.

---

## Disaster Recovery Strategy

The system follows a primary-active / secondary-standby model.

### Failure Scenario

If the primary region becomes unavailable:

1. Monitoring systems detect the outage.
2. DNS failover (via Route 53) redirects traffic to the secondary region.
3. Secondary region infrastructure becomes active.
4. Application services resume with minimal downtime.

---

## High Availability Design

- Multi-AZ subnet distribution
- Load-balanced application tier
- Redundant infrastructure across regions
- Stateless application layer design (recommended)

---

## Security Considerations

- Public-facing components isolated in public subnets
- Application components deployed in private subnets
- Security groups restrict access between layers
- S3 buckets configured with public access blocked
- Logging and monitoring (CloudWatch, CloudTrail) recommended

---

## Future Enhancements

- RDS Multi-AZ deployment
- Cross-region RDS read replicas
- Route 53 health checks
- Automated failover scripts
- AWS Backup integration
- GuardDuty for threat detection
- AWS Config for compliance monitoring
