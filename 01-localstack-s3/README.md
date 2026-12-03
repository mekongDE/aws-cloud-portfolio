# 01 – LocalStack and S3

> **Note:** Everything runs locally against [LocalStack](https://www.localstack.cloud/) (AWS emulation). No real AWS account or resources are used.

## Goal

Run [LocalStack](https://localstack.cloud/) locally with Docker, point the AWS CLI at it, and create an S3 bucket with a test upload. Everything runs locally, so no AWS account or costs are involved.

## What I did

1. Checked the Docker installation
2. Started LocalStack with Docker
3. Pointed the AWS CLI at LocalStack
4. Created an S3 bucket
5. Uploaded a test file
6. Verified the upload

## Setup

Prerequisites: Docker, AWS CLI and a free LocalStack account. The auth token is stored in the environment variable `LOCALSTACK_AUTH_TOKEN`.

```powershell
docker run --rm -it -p 4566:4566 -e LOCALSTACK_AUTH_TOKEN=$env:LOCALSTACK_AUTH_TOKEN localstack/localstack
```

In a second terminal, point the AWS CLI at LocalStack:

```powershell
$env:AWS_ACCESS_KEY_ID="test"
$env:AWS_SECRET_ACCESS_KEY="test"
$env:AWS_DEFAULT_REGION="eu-central-1"
$env:AWS_ENDPOINT_URL="http://localhost:4566"
```

## Steps

1. Create the bucket and check that it exists:

```powershell
aws s3 mb s3://mein-erster-localstack-bucket
aws s3 ls
```

2. Upload a test file and verify it:

```powershell
aws s3 cp testdatei.txt s3://mein-erster-localstack-bucket/
aws s3 ls s3://mein-erster-localstack-bucket
```

## Result

The bucket `mein-erster-localstack-bucket` and the test file exist in the local LocalStack environment.

## Screenshots

### 1. Docker version

![Docker version](screenshots/01-docker-version.png)

### 2. LocalStack running

![LocalStack running](screenshots/02-localstack-ready.png)

### 3. S3 bucket and upload

![S3 bucket and upload](screenshots/03-s3-bucket-upload.png)

## Problem on first start

LocalStack exited with exit code 55 ("License activation failed").

- **Cause:** Since March 2026, the `localstack/localstack:latest` image requires an auth token, even for community features. Without it, the container stops at startup.
- **Solution:** Created a free LocalStack Hobby account, stored the token in the environment variable `LOCALSTACK_AUTH_TOKEN` and passed it to the container with `-e`. The token is not stored in this repository.

## What I learned

- LocalStack replaces real AWS for local practice. The AWS CLI only talks to it once `AWS_ENDPOINT_URL` points to `http://localhost:4566`.
- Secrets such as the auth token belong in environment variables, never in the repository.
- Exit codes and startup logs show the cause of a failed container quickly.

## Limitations

LocalStack emulates AWS locally, so this is hands-on practice and not production operation on real AWS. Credentials in this setup are dummy values for local use only.

## Next steps

Create an IAM role with least-privilege access to this bucket (project 02).
