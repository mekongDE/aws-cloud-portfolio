# 04 - Terraform IAM on LocalStack

> **Note:** Everything runs locally against [LocalStack](https://www.localstack.cloud/) (AWS emulation). No real AWS account or resources are used.

This project rebuilds the S3 bucket, IAM role and least-privilege policy from project 02 as Terraform code. Everything runs locally against LocalStack, so no real AWS account is needed and no costs occur.

## What it creates

| Resource | Name | Purpose |
|---|---|---|
| `aws_s3_bucket` | `terraform-iam-demo-bucket` | Demo bucket |
| `aws_iam_policy` | `tf-s3-bucket-policy` | Least-privilege access to that bucket |
| `aws_iam_role` | `tf-s3-bucket-role` | Role that can be assumed in the local account |
| `aws_iam_role_policy_attachment` | - | Links policy and role |

## Least privilege

The policy is built with the `aws_iam_policy_document` data source and allows only:

- `s3:ListBucket` on the bucket itself
- `s3:GetObject` and `s3:PutObject` on the objects in the bucket

The bucket ARN is not hard-coded. It comes from a reference to `aws_s3_bucket.this.arn`, so Terraform knows that the bucket has to exist before the policy.

## Variables and outputs

Names and the trusted account ID are not hard-coded. They are variables in `variables.tf`:

| Variable | Default | Purpose |
|---|---|---|
| `bucket_name` | `terraform-iam-demo-bucket` | Name of the S3 bucket |
| `role_name` | `tf-s3-bucket-role` | Name of the IAM role |
| `policy_name` | `tf-s3-bucket-policy` | Name of the IAM policy |
| `trusted_account_id` | `000000000000` | Account allowed to assume the role |

The defaults match the earlier names, so adding variables did not change the existing infrastructure. They can be overridden, for example:

```powershell
terraform plan -var="bucket_name=my-other-bucket"
```

`outputs.tf` exposes `bucket_name`, `role_arn` and `policy_arn`. Run `terraform output` to read them.

## Files

- `providers.tf`: AWS provider pointing to LocalStack
- `main.tf`: S3 bucket
- `iam.tf`: trust policy, access policy, role and attachment
- `variables.tf`: input variables with defaults
- `outputs.tf`: bucket name, role ARN and policy ARN

## Usage

```powershell
terraform init
terraform plan
terraform apply
terraform output
terraform destroy
```

AWS CLI checks need these variables in the current PowerShell window:

```powershell
$env:AWS_ACCESS_KEY_ID="test"
$env:AWS_SECRET_ACCESS_KEY="test"
$env:AWS_DEFAULT_REGION="eu-central-1"
$env:AWS_ENDPOINT_URL="http://localhost:4566"
```

## Screenshots

### 1. Plan: 4 resources to add

![terraform plan part 1](screenshots/01-terraform-plan-1.png)

![terraform plan part 2](screenshots/01-terraform-plan-2.png)

### 2. Apply and verification

Terraform created the bucket first. The policy followed once the bucket ARN was known, and the attachment came last.

![terraform apply part 1](screenshots/02-terraform-apply-1.png)

![terraform apply part 2](screenshots/02-terraform-apply-2.png)

![bucket and attached policy verified with the AWS CLI](screenshots/03-iam-checks.png)

### 3. Outputs

`terraform output` shows the bucket name and the ARNs of the role and policy.

![terraform output](screenshots/03b-terraform-output.png)

### 4. Destroy and verification

![terraform destroy part 1](screenshots/04-terraform-destroy-1.png)

![terraform destroy part 2](screenshots/04-terraform-destroy-2.png)

![resources removed, older projects untouched](screenshots/05-verification.png)

## Notes

- LocalStack does not strictly enforce IAM by default, so the policy is not tested for denied access here.
- The role and bucket from the earlier CLI projects stay untouched. Terraform only manages its own four resources.
