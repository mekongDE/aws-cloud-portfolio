# 07 – GitHub Actions for Terraform

A workflow checks on every push to `main` and on every pull request whether the Terraform code of projects 03 to 05 is properly formatted and valid.

## What Is Checked

- `terraform fmt -check -recursive` across the whole repo
- `terraform init -backend=false` and `terraform validate` for `03-terraform-basics`, `04-terraform-iam` and `05-terraform-vpc` (matrix, run in parallel)

The workflow is located at [`.github/workflows/terraform.yml`](../.github/workflows/terraform.yml).

## Result

First run, everything green:

![Successful run](screenshots/01-actions-green.png)

## Failure Case

An incorrectly indented line in `05-terraform-vpc/variables.tf` makes the `fmt` job fail (exit code 3 from `terraform fmt -check`). The `validate` jobs stay green because the code is valid and only the formatting is wrong.

![fmt fails](screenshots/02-actions-fmt-failed.png)

After running `terraform fmt -recursive` and pushing a new commit, the pipeline passes again:

![After the fix](screenshots/03-actions-fixed.png)

## Security

- No secrets and no AWS credentials in the workflow
- `permissions: contents: read` (least privilege)
- `.terraform.lock.hcl` is committed, so `terraform init` verifies providers by hash
- `-backend=false`: nothing is deployed, only checked

## What I Learned

- How a workflow is structured (triggers, jobs, steps)
- Matrix strategy for multiple directories
- A pipeline as a quality gate before `main`
- Committing directly to `main` bypasses this gate. A branch and a pull request with a status check is the better approach.
