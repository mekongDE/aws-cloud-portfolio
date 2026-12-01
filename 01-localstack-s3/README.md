# 01 – LocalStack and S3

## Goal

Run LocalStack locally with Docker, point the AWS CLI at it, and create an S3 bucket with a test upload.

> LocalStack is a local AWS emulation, not a real AWS production environment.

## What I did

1. Checked the Docker installation
2. Started LocalStack with Docker
3. Pointed the AWS CLI at LocalStack
4. Created an S3 bucket
5. Uploaded a test file
6. Verified the upload

## Commands

Start LocalStack (the auth token is read from an environment variable):

```powershell
docker run --rm -it -p 4566:4566 -e LOCALSTACK_AUTH_TOKEN=$env:LOCALSTACK_AUTH_TOKEN localstack/localstack
```

Point the AWS CLI at LocalStack, for example with the helper script from this repository:

```powershell
. .\scripts\set-aws-env.ps1
```

Create the bucket, upload a file and verify it:

```powershell
aws s3 mb s3://mein-erster-localstack-bucket
aws s3 ls
aws s3 cp testdatei.txt s3://mein-erster-localstack-bucket/
aws s3 ls s3://mein-erster-localstack-bucket
```

## Result

The bucket `mein-erster-localstack-bucket` and the test file exist in the local LocalStack environment.

## Screenshots

| Step | Screenshot |
|------|------------|
| Docker version | ![Docker version](screenshots/01-docker-version.png) |
| LocalStack running | ![LocalStack running](screenshots/02-localstack-ready.png) |
| S3 bucket and upload | ![S3 bucket and upload](screenshots/03-s3-bucket-upload.png) |

## Problem on first start

LocalStack exited with exit code 55 ("License activation failed").

**Cause:** Since March 2026, the `localstack/localstack:latest` image requires an auth token, even for community features. Without it, the container stops at startup.

**Solution:**

- Created a free LocalStack Hobby account.
- Stored the auth token in the environment variable `LOCALSTACK_AUTH_TOKEN` and passed it to the container with `-e`.
- The token is not stored in this repository.

## Note

LocalStack emulates AWS locally. This project is hands-on practice, not production operation on real AWS.
