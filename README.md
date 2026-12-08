# AWS Cloud Portfolio

Hands-on projects while I train as a cloud engineer. Everything runs locally with LocalStack, so no AWS costs. The projects cover S3, IAM with least privilege, Infrastructure as Code with Terraform, including networking (VPC, subnets, security groups) and container orchestration with Kubernetes (kind).

## Projects

| # | Project | Topics |
|---|---|---|
| 01 | [LocalStack S3](01-localstack-s3) | S3 buckets, AWS CLI |
| 02 | [LocalStack IAM](02-localstack-iam) | IAM roles, least privilege |
| 03 | [Terraform Basics](03-terraform-basics) | Infrastructure as Code, S3 |
| 04 | [Terraform IAM](04-terraform-iam/) | Bucket, IAM role and least-privilege policy as code on LocalStack |
| 05 | [Terraform VPC](05-terraform-vpc/) | VPC with public/private subnets, internet gateway, route tables and layered security groups |
| 06 | [Kubernetes with kind](06-kubernetes-kind/) | Local Kubernetes cluster, Deployment with 2 replicas, Service, port-forward, self-healing |
| 07 | [GitHub Actions](07-github-actions/) | CI for Terraform: fmt check and validate with a matrix over three projects |

## Tools

Docker, LocalStack, AWS CLI, Terraform, Kubernetes (kind, kubectl), PowerShell, Git, GitHub Actions

## Quick start

Prerequisites: Docker, AWS CLI, Terraform and a free LocalStack account. The auth token must be stored in the environment variable `LOCALSTACK_AUTH_TOKEN`. It is never part of this repository.

Start LocalStack and point the AWS CLI to it:

```text
.\scripts\start-localstack.ps1
. .\scripts\set-aws-env.ps1
```

Stop LocalStack:

```powershell
docker compose down
```

The helper scripts only contain dummy credentials for LocalStack.
