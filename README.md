# AWS EC2 + ALB Infrastructure — Terraform

Production-like AWS infrastructure using Terraform with a modular, multi-environment design. Deploys a highly available, load-balanced web application with EC2 instances in private subnets.

---

## Architecture

![Architecture Diagram](./architecture.svg)

```
User (Internet)
      │
      ▼
Internet Gateway
      │
      ▼
Application Load Balancer  ◄── Public Subnets (AZ-1, AZ-2)
      │
      ├──────────────────────┐
      ▼                      ▼
EC2 Instance 1          EC2 Instance 2
(Private Subnet AZ-1)   (Private Subnet AZ-2)
      │
      ▼
NAT Gateway  ──► Internet (outbound only)

Terraform State ──► S3 + DynamoDB (remote backend)
```

**Traffic flow:** User → IGW → ALB → Target Group → EC2 (nginx)  
**Outbound (EC2 → internet):** EC2 → NAT Gateway → IGW

---

## Project Structure

```
terraform-project/
├── environments/
│   ├── dev/
│   │   ├── main.tf           # Module calls
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── backend.tf        # S3 + DynamoDB remote state
│   │   └── terraform.tfvars.example
│   ├── stage/
│   └── prod/
│
├── modules/
│   ├── vpc/                  # VPC, subnets, IGW, NAT, route tables
│   ├── security-group/       # ALB SG + EC2 SG
│   ├── ec2/                  # EC2 instances + userdata
│   └── alb/                  # ALB, listener, target group
│
└── userdata/
    ├── ec2-1.sh
    └── ec2-2.sh
```

---

## Environments

| Environment | Status | Notes |
|-------------|--------|-------|
| `dev` | ✅ Deployed & tested | Fully working |
| `stage` | 📁 Files present, not deployed | Ready to use |
| `prod` | 📁 Files present, not deployed | Ready to use |

> **Forking this repo?** `stage/` and `prod/` environments are pre-configured. Add your own `terraform.tfvars` in each directory and run `terraform init && terraform apply` to deploy them independently.

---

## Core Components

| Component | Details |
|-----------|---------|
| VPC | `10.0.0.0/16`, DNS enabled |
| Public Subnets | `10.0.1.0/24` (AZ-1), `10.0.2.0/24` (AZ-2) — ALB + NAT GW |
| Private Subnets | `10.0.101.0/24` (AZ-1), `10.0.102.0/24` (AZ-2) — EC2 |
| ALB | Internet-facing, HTTP :80, round-robin |
| EC2 | t2.micro, nginx, no public IP |
| NAT Gateway | Public subnet AZ-1, EIP attached |
| Remote State | S3 bucket + DynamoDB lock table |

---

## Security Groups

**ALB SG**
- Inbound: HTTP :80 from `0.0.0.0/0`
- Outbound: All traffic

**EC2 SG**
- Inbound: HTTP :80 from ALB SG only
- Inbound: SSH :22 from your IP only
- Outbound: All traffic

EC2 instances have no public IP and are not directly reachable from the internet.

---

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.0
- AWS CLI configured (`aws configure`)
- S3 bucket created for remote state
- DynamoDB table created for state locking (`LockID` as partition key)
- EC2 key pair created in target region

---

## Usage

```bash
# 1. Clone the repo
git clone https://github.com/ArshadKhan-007/AWS-EC2-ALB-TERRAFORM-INFRA.git
cd terraform-project/environments/dev

# 2. Copy and fill in your values
cp terraform.tfvars.example terraform.tfvars

# 3. Initialize (pulls providers + configures backend)
terraform init

# 4. Preview
terraform plan

# 5. Deploy
terraform apply
```

---

## Inputs (`terraform.tfvars`)

| Variable | Description | Example |
|----------|-------------|---------|
| `environment` | Environment name | `dev` |
| `vpc_cidr` | VPC CIDR block | `10.0.0.0/16` |
| `public_subnet_1_cidr` | Public subnet AZ-1 | `10.0.1.0/24` |
| `public_subnet_2_cidr` | Public subnet AZ-2 | `10.0.2.0/24` |
| `private_subnet_1_cidr` | Private subnet AZ-1 | `10.0.101.0/24` |
| `private_subnet_2_cidr` | Private subnet AZ-2 | `10.0.102.0/24` |
| `az_1` | Availability zone 1 | `us-east-1a` |
| `az_2` | Availability zone 2 | `us-east-1b` |
| `ami_id` | EC2 AMI ID | `ami-091138d0f0d41ff90` |
| `instance_type` | EC2 instance type | `t2.micro` |
| `ec2_root_volume_size` | Root volume size (GB) | `8` |
| `ec2_root_volume_type` | Root volume type | `gp3` |

---

## Outputs

| Output | Description |
|--------|-------------|
| `alb_dns_name` | ALB DNS — use this to access the app |
| `vpc_id` | VPC ID |
| `ec2_1_public_ip` | EC2 Instance 1 IP |
| `ec2_2_public_ip` | EC2 Instance 2 IP |

After apply, hit the ALB DNS in your browser. Refresh to see round-robin between Server 1 and Server 2.

---

## Teardown

```bash
terraform destroy
```

> **Note:** Remote state in S3/DynamoDB is not destroyed by this command. Delete manually if needed.

---

## Concepts Covered

- Infrastructure as Code (Terraform)
- Modular Terraform architecture
- AWS VPC — public/private subnet design
- Application Load Balancer + Target Groups
- Security Group chaining (ALB → EC2)
- NAT Gateway for private subnet outbound access
- Remote state management (S3 + DynamoDB locking)
- EC2 bootstrapping via userdata scripts
- Multi-environment deployment (dev / stage / prod)
