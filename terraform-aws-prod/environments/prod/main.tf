terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.75"
    }
  }

  required_version = ">= 1.17.0"
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr = "10.0.0.0/16"

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  private_app_subnets = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]

  private_db_subnets = [
    "10.0.21.0/24",
    "10.0.22.0/24"
  ]

  azs = [
    "us-east-2a",
    "us-east-2b"
  ]
}

module "security_group" {
  source = "../../modules/security_group"

  vpc_id = module.vpc.vpc_id
}

module "s3" {
  source = "../../modules/s3"
}

module "dynamodb" {
  source = "../../modules/dynamo-DB"
}

module "rds" {
  source = "../../modules/rds"

  private_db_subnets = module.vpc.private_db_subnets
  rds_sg             = module.security_group.rds_sg
  db_password        = var.db_password
}

module "alb" {
  source = "../../modules/alb"

  public_subnets = module.vpc.public_subnets
  alb_sg         = module.security_group.alb_sg
  vpc_id         = module.vpc.vpc_id
}

module "asg" {
  source = "../../modules/asg"

  private_app_subnets = module.vpc.private_app_subnets
  app_sg              = module.security_group.app_sg
  target_group_arn    = module.alb.target_group_arn
}

module "sns" {
  source = "../../modules/sns"
}

module "route53" {
  source = "../../modules/route53"

  alb_dns     = module.alb.alb_dns
  alb_zone_id = module.alb.alb_zone_id
}

