terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
    region = var.aws_region
}
resource "aws_instance" "Lab" {
    ami           = "ami-0d5994d8bd96ddfb9"
    instance_type = var.instance_type

    tags = {
        Name = "Terra_Lab"
    }
}
resource "aws_s3_bucket" "Lab_Bucket" {
    bucket = var.bucket_name

    tags = {
        Name        = "Lab_Bucket"
        Environment = var.environment
    }
}

resource "aws_s3_bucket_acl" "Lab_Bucket_ACL" {
    bucket = aws_s3_bucket.Lab_Bucket.id
    acl    = var.bucket_acl  
}   
resource "aws_vpc" "Lab_VPC" {
    cidr_block = var.vpc_id
     enable_dns_support   = true
     enable_dns_hostnames = true

    tags = {
        Name = "Lab_VPC"
    }
}
resource "aws_subnet" "Public" {
    vpc_id            = aws_vpc.Lab_VPC.id
    cidr_block        = var.subnet_cidr
    availability_zone = "${var.aws_region}a"

    tags = {
        Name = "Lab_Subnet"
    }
}