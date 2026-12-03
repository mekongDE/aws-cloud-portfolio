# 03 – Terraform Basics: S3 Bucket on LocalStack

> **Note:** Everything runs locally against [LocalStack](https://www.localstack.cloud/) (AWS emulation). No real AWS account or resources are used.

## Goal

Create and destroy AWS infrastructure with Terraform (Infrastructure as Code) instead of manual CLI commands. Everything runs locally against [LocalStack](https://localstack.cloud/), so no AWS account or costs are involved.

## Files

| File | Purpose |
|---|---|
| `providers.tf` | AWS provider pointing to LocalStack (`localhost:4566`) with dummy credentials |
| `main.tf` | One S3 bucket resource |
| `.gitignore` | Excludes `.terraform/` and state files from the repo |
| `.terraform.lock.hcl` | Pins the provider version |

## Workflow

```powershell
terraform init      # download the AWS provider
terraform plan      # preview changes
terraform apply     # create the bucket
aws s3 ls           # verify the bucket exists in LocalStack
terraform destroy   # remove the bucket again
aws s3 ls           # verify it is gone
```

## Screenshots

### 1. Plan: preview of the changes

![terraform plan](screenshots/01-terraform-plan.png)

### 2. Apply: bucket created and verified

![terraform apply and verification](screenshots/02-terraform-apply.png)

### 3. Destroy: bucket removed and verified

![terraform destroy and verification](screenshots/03-terraform-destroy.png)

## What I learned

- Terraform follows a fixed workflow: `init`, `plan`, `apply`, `destroy`.
- `plan` shows what will change before anything is created.
- Pointing the AWS provider to custom endpoints lets Terraform manage LocalStack instead of real AWS.
- State files and the `.terraform` folder must not be committed to Git.

## Limitations

LocalStack emulates AWS, so behavior can differ from real AWS in edge cases. Credentials in `providers.tf` are dummy values for local use only.

## Next steps

Rebuild the IAM role and policy from project 02 in Terraform, then extend to VPC, variables and outputs (week 3).
