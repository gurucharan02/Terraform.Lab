variable "aws_region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "us-east-2"
}

variable "instance_type" {
  description = "The instance type for the EC2 instance"
  type        = string
  default     = "t8i.small"
}

variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
  default     = "lab-bucket-terraform-2024"
}

variable "environment" {
  description = "The environment for the resources"
  type        = string
  default     = "dev"
}

variable "bucket_acl" {
  description = "The ACL for the S3 bucket"
  type        = string
  default     = "private"
}
variable "vpc_id" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}
variable "subnet_cidr" {
  description = "The CIDR block for the subnet"
  type        = string
  default     = "10.0.1.0/24"
}
variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "Terraform_Project"
}
