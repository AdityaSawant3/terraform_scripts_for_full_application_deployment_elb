terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.region
  access_key = var.access_key
  secret_key = var.secret_key
}

# -----------------------------
# 1️⃣ VPC Module
# -----------------------------
module "vpc" {
  source = "./modules/vpc"

  # Example variables your VPC module may need
  vpc_cidr        = "10.0.0.0/16"
  public_subnets_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
}

# -----------------------------
# 2️⃣ ALB Module
# -----------------------------
module "alb" {
  source = "./modules/alb"

  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
}

# -----------------------------
# 3️⃣ EC2 / ASG Module
# -----------------------------
module "ec2" {
  source = "./modules/ec2"

  ami_id            = var.ami_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  my_ip             = var.my_ip                # For SSH SG
  alb_sg_id         = module.alb.lb_sg_id      # ALB security group for instance SG
  target_group_arn  = module.alb.tg_arn        # ASG attachment
  public_subnets    = module.vpc.public_subnets
  vpc_id            = module.vpc.vpc_id
}
