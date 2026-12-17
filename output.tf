output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "subnet_id" {
  description = "ID of the subnet"
  value       = aws_subnet.lab.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "project_name" {
  description = "Project name"
  value       = var.project_name
}
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.lab.id
}