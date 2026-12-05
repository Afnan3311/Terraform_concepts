variable "region" {
  default = "us-east-1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "ami" {
  default = "ami-0d6dd9e8265d48906" # Amazon Linux 2023 (us-east-1)
}
