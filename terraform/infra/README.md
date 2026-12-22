## Installation

Run the following and change the needed values
cp terraform.tfvars.example terraform.tfvars

## Infrastructure Costs

Below is a detailed hourly cost breakdown for deploying the infrastructure.

### Resources With Ongoing Costs

NAT Gateways — Billed per hour (~\$0.045/hr in us-east-1, roughly $33/month each) plus per-GB data processing (~$0.045/GB), whether or not traffic is flowing; two per-AZ gateways multiply that baseline.

Elastic IPs (EIPs) — Public IPv4 addresses carry an hourly charge (~$0.005/IP/hr, roughly $3.65/month each) for both attached and unattached addresses.

ALB (Application Load Balancer) — Hourly balancer fee plus LCU usage charges once provisioned.

ECS Fargate Tasks — Billed continuously while tasks are running based on vCPU and memory seconds.

RDS PostgreSQL (db.t4g.micro) — Hourly instance charge plus storage and I/O fees while active.

Secrets Manager Secrets — Monthly per-secret charge plus API request fees.

CloudWatch Alarms / Dashboards / High-Volume Logs — Alarms, custom dashboards, and log ingestion/storage can add recurring charges beyond minimal lab logs.

### Resources Without Ongoing Base Costs

VPC, Subnets, Route Tables, and Internet Gateway — Core networking containers themselves have no hourly charge.

S3 Gateway VPC Endpoint — Free (no hourly or per-GB endpoint fee), which is why it helps offload S3/ECR layer traffic from NAT Gateways.

Security Groups — Free.

IAM OIDC Provider & IAM Roles/Policies — Free.

S3 Remote State Bucket — No base fee; tiny storage/request costs for a small terraform.tfstate file (and versioning history).

ECR Repository (with Lifecycle Policy) — No base fee; pay only for stored image GBs (kept small by expiring untagged images and capping retained builds) and optional scanning.

CloudWatch Log Groups (Baseline) — Free to define; costs only show up from actual ingested log volume and retention.
