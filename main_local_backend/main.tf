terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# Grab your default AWS VPC
data "aws_vpc" "default" {
  default = true
}

# Simple security group for SSH, HTTP, and HTTPS
resource "aws_security_group" "sg" {
  name   = "web-ssh-sg"
  vpc_id = data.aws_vpc.default.id

  # SSH
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTPS
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound traffic so the VM can reach the internet
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# The Virtual Machine
resource "aws_instance" "vm" {
  ami                         = var.ami
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.sg.id]
  associate_public_ip_address = true

  tags = {
    Name = "HardVM"
  }
}




#############################################################
#######################S3 Bucket##########################


# 1. Create the S3 Bucket
resource "aws_s3_bucket" "my_bucket" {
  bucket = "afnan1-unique-bucket-name-2026" # Must be globally unique

  tags = {
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}

# 2. (Optional) Enable Versioning
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.my_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

# 3. (Optional) Block Public Access (Recommended for security)
resource "aws_s3_bucket_public_access_block" "public_access_block" {
  bucket                  = aws_s3_bucket.my_bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}





###############DynamDB#################
resource "aws_dynamodb_table" "basic_table" {
  name         = "WebStorage"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id" # Mandatory partition key placeholder

  attribute {
    name = "id"
    type = "S" # String type (can hold UUIDs, auto-generated IDs, etc.)
  }
}

output "ec2_instance_name" {
  value = aws_instance.vm.tags["Name"]
}

output "security_group_name" {
  value = aws_security_group.sg.name
}

output "s3_bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.basic_table.name
}
