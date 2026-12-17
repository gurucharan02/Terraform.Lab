output "vpc_id" {
  description = "ID of VPC"
  value = aws_vpc.main.id
}
output "subnet_id" {
  description = "ID of the subnet"
  value       = aws_subnet.public.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "project_name" {
  description = "Project name"
  value       = var.project_name
}
output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.Lab_Bucket.bucket
}

