# 02 – IAM Role with Least-Privilege S3 Access (LocalStack)

> **Note:** Everything runs locally against [LocalStack](https://www.localstack.cloud/) (AWS emulation). No real AWS account or resources are used.

## Goal

Create an IAM role that can only access **one specific S3 bucket**, following the principle of least privilege. Everything runs locally with [LocalStack](https://localstack.cloud/) and the AWS CLI, so no real AWS account or costs are involved.

## What I built

| Resource | Name | Purpose |
|---|---|---|
| IAM role | `s3-bucket-rolle` | Identity that can be assumed to access the bucket |
| IAM policy | `s3-bucket-policy` | Defines what the role is allowed to do |
| Trust policy | `trust-policy.json` | Defines who may assume the role |
| Permissions policy | `s3-policy.json` | Defines allowed S3 actions |

## Permissions

The policy allows only:

- `s3:ListBucket` on the bucket `mein-erster-localstack-bucket`
- `s3:GetObject` and `s3:PutObject` on the objects inside that bucket

Everything else is denied by default. The role cannot delete objects, change bucket settings, or touch any other bucket.

## Setup

Prerequisites: Docker, AWS CLI, LocalStack running on port 4566.

```powershell
$env:AWS_ACCESS_KEY_ID="test"
$env:AWS_SECRET_ACCESS_KEY="test"
$env:AWS_DEFAULT_REGION="eu-central-1"
$env:AWS_ENDPOINT_URL="http://localhost:4566"
```

## Steps

1. Create the role with the trust policy:

```powershell
aws iam create-role --role-name s3-bucket-rolle --assume-role-policy-document file://trust-policy.json
```

2. Create the permissions policy:

```powershell
aws iam create-policy --policy-name s3-bucket-policy --policy-document file://s3-policy.json
```

3. Attach the policy to the role:

```powershell
aws iam attach-role-policy --role-name s3-bucket-rolle --policy-arn arn:aws:iam::000000000000:policy/s3-bucket-policy
```

4. Verify:

```powershell
aws iam list-attached-role-policies --role-name s3-bucket-rolle
```

## Screenshots

### 1. Policy created

![Policy created](screenshots/01-create-policy.png)

### 2. Policy attached to the role

![Policy attached to role](screenshots/02-list-attached-role-policies.png)

## What I learned

- A role needs two policies: a **trust policy** (who can assume it) and a **permissions policy** (what it can do).
- Least privilege means scoping actions and resources as narrowly as possible. Bucket-level actions (`ListBucket`) and object-level actions (`GetObject`, `PutObject`) need different resource ARNs.
- Command-line tools can fail on JSON files with the wrong encoding. PowerShell needs `-Encoding ascii` when writing them.
- I hit a `NoSuchEntity` error when attaching the policy because it had not been created yet. Checking with `list-policies` helped me find the cause.

## Limitations

LocalStack does not strictly enforce IAM policies by default, so this setup shows the configuration but does not block requests. Enforcement can be enabled with LocalStack's IAM enforcement feature. On real AWS the same policy would be enforced.

## Next steps

Recreate the same setup with Terraform (infrastructure as code).
