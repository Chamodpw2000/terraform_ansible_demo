output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "ec2_instance_ids" {
  description = "IDs of the EC2 instances"
  value       = module.ec2.instance_ids
}

output "ec2_public_ips" {
  description = "Public IP addresses of the EC2 instances"
  value       = module.ec2.public_ips
}

output "ec2_private_ips" {
  description = "Private IP addresses of the EC2 instances"
  value       = module.ec2.private_ips
}

output "ec2_security_group_id" {
  description = "Security group ID attached to EC2 instances"
  value       = module.ec2.security_group_id
}

output "ec2_private_key_pem" {
  description = "Private key for SSH access (save this immediately after apply)"
  value       = module.ec2.private_key_pem
  sensitive   = true
}