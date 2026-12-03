# 05 - Terraform VPC on LocalStack

> **Note:** Everything runs locally against [LocalStack](https://www.localstack.cloud/) (AWS emulation). No real AWS account or resources are used.

## Goal

Build a basic network layout with Terraform: a VPC with two public and two private subnets across two Availability Zones, an internet gateway, route tables, and two layered security groups (web tier and app tier).

## Setup / Steps

Prerequisites: Docker, LocalStack running, AWS CLI and Terraform installed (see the main README and `scripts/`).

```powershell
.\scripts\start-localstack.ps1
.\scripts\set-aws-env.ps1
cd 05-terraform-vpc
terraform init
terraform plan
terraform apply
```

Files:

| File | Purpose |
|------|---------|
| `main.tf` | AWS provider pointed at LocalStack endpoints |
| `variables.tf` | Region, CIDR blocks, AZs, project name |
| `vpc.tf` | VPC, internet gateway, subnets, route tables |
| `security.tf` | Web and app security groups with ingress/egress rules |
| `outputs.tf` | VPC, subnet and security group IDs |

Network design:

- VPC `10.0.0.0/16`
- Public subnets `10.0.1.0/24` and `10.0.2.0/24` (route to the internet gateway)
- Private subnets `10.0.11.0/24` and `10.0.12.0/24` (no route to the internet)
- Web SG: HTTP (80) and HTTPS (443) from anywhere
- App SG: port 8080 only from the web SG

## Screenshots

### Plan

![terraform plan](screenshots/01-plan.png)

### Apply and outputs

![terraform apply](screenshots/02-apply.png)

### Verification with the AWS CLI

![describe vpcs and subnets](screenshots/03-describe.png)

The `172.31.x.x` entries belong to the default VPC that LocalStack creates automatically.

### Known diff on the security group rule

![plan drift](screenshots/04-drift.png)

### Destroy

![terraform destroy](screenshots/05-destroy.png)

## What I learned

- Planning CIDR ranges for public and private subnets across two AZs
- How route tables and associations make a subnet public or private
- Referencing a security group instead of an IP range to restrict access between tiers
- Using `count`, variables and outputs to keep the code reusable
- Reading `terraform plan` output and understanding drift

## Limitations

- Runs on LocalStack only. Network isolation and security group rules are not enforced.
- No NAT gateway, so the private subnets have no outbound internet access.
- After `apply`, `terraform plan` reports one in-place change on `aws_vpc_security_group_ingress_rule.app_from_web`. LocalStack returns the referenced security group ID with an account prefix (`000000000000/sg-...`), which differs from the value in the code. I expect this not to happen on real AWS, but I have not verified it there.

## Next steps

- Add a NAT gateway and an EC2 instance in a private subnet (on real AWS or a cost-aware setup)
- Turn the network into a reusable Terraform module
- Run Kubernetes (kind or minikube) and deploy a sample app (week 4)
