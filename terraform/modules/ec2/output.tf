output "instance_ids" {
  description = "IDs of the EC2 instances"
  value       = aws_instance.main[*].id
}

output "public_ips" {
  description = "Public IP addresses of the EC2 instances"
  value       = aws_instance.main[*].public_ip
}

output "private_ips" {
  description = "Private IP addresses of the EC2 instances"
  value       = aws_instance.main[*].private_ip
}

output "security_group_id" {
  description = "ID of the security group attached to the EC2 instances"
  value       = aws_security_group.main.id
}

output "private_key_pem" {
  description = "Private key for SSH access (save this immediately after apply)"
  value       = tls_private_key.main.private_key_pem
  sensitive   = true
}


