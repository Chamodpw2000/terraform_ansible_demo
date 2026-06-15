
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }

  backend "s3" {
    bucket = "demo-terraform-eks-chamod-state-bucket-chamod-apsouth1-20250818"
    key = "terraform.tfstate"
    region  = "ap-south-1"
    dynamodb_table = "terraform-eks-state-locks" 
    encrypt = true
  }
}

provider "aws" {
  region = "ap-south-1"
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = var.vpc_cidr
  availability_zones = var.availability_zones
  public_subnet_cidrs = var.public_subnet_cidrs
}

module "ssh_key" {
  source   = "./modules/ssh_key"
  key_name = var.ssh_key_name
}

module "ec2" {
  source = "./modules/ec2"

  name             = var.ec2_name
  ami_id           = var.ec2_ami_id
  instance_type    = var.ec2_instance_type
  subnet_id        = module.vpc.public_subnet_ids[0]
  vpc_id           = module.vpc.vpc_id
  key_name         = module.ssh_key.key_name
  instance_count   = var.ec2_instance_count
  allowed_ssh_cidr = var.ec2_allowed_ssh_cidr
}