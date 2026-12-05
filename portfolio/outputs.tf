
# Ansible Server Details
output "ansible_server_name" {
  value = aws_instance.ansible_server.tags["Name"]
}

output "ansible_server_public_ip" {
  value = aws_instance.ansible_server.public_ip
}

output "ansible_server_region" {
  value = var.region
}

# Target Node 1 Details
output "targetnode1_name" {
  value = aws_instance.targetnode1.tags["Name"]
}

output "targetnode1_public_ip" {
  value = aws_instance.targetnode1.public_ip
}

output "targetnode1_region" {
  value = var.region
}

