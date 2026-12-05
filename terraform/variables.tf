variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "bucket_name" {
  description = "S3 bucket name suffix"
  type        = string
  default     = "terraform-states"
}

variable "dynamodb_table_name" {
  description = "DynamoDB table name for Terraform state locking"
  type        = string
  default     = "terraform-lock"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name"
  type        = string
  default     = "terraform-jenkins"
}

variable "allowed_cidr" {
  description = "IP range allowed for SSH and Jenkins access"
  type        = string
  default     = "0.0.0.0/0"
}
