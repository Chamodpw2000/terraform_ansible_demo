variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}
variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
}

variable "ssh_key_name" {
  description = "Name for the new EC2 key pair that will be created"
  type        = string
  default     = "generated-key"
}

variable "ec2_instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
  default     = 1
}
variable "ec2_allowed_ssh_cidr" {
  description = "CIDR block allowed to reach port 22 (restrict to your IP in production)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "ec2_name" {
  description = "Name prefix for EC2 resources"
  type        = string
  default     = "kv"
}

variable "ec2_ami_id" {
  description = "AMI ID for the EC2 instance (Ubuntu 22.04 LTS in us-east-1)"
  type        = string
  default     = "ami-091138d0f0d41ff90"
}

variable "ec2_instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}