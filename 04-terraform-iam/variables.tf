variable "bucket_name" {
  description = "Name des S3-Buckets"
  type        = string
  default     = "terraform-iam-demo-bucket"
}

variable "role_name" {
  description = "Name der IAM-Rolle"
  type        = string
  default     = "tf-s3-bucket-role"
}

variable "policy_name" {
  description = "Name der IAM-Policy"
  type        = string
  default     = "tf-s3-bucket-policy"
}

variable "trusted_account_id" {
  description = "Konto-ID, die die Rolle annehmen darf"
  type        = string
  default     = "000000000000"
}
