variable "aws_region" { default = "eu-central-1" }
variable "project_name" { default = "cloud-portfolio" }
variable "vpc_cidr" { default = "10.0.0.0/16" }
variable "public_subnet_cidrs" { default = ["10.0.1.0/24", "10.0.2.0/24"] }
     variable "private_subnet_cidrs" { default = ["10.0.11.0/24", "10.0.12.0/24"] }
variable "azs" { default = ["eu-central-1a", "eu-central-1b"] }
