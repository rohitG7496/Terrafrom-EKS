terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket = "demo-terra-remote"
    key = "terraform.tfstate"
    region = "us-east-1"
  } 
}
provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "./modules/vpc"

  cidr_block = var.vpc_cidr
  availability_zones = var.availability_zone
  pvt_subnet_cidr = var.private_subnet_cidr
  pub_subnet_cidr = var.public_subnet_cidr
}

module "eks" {
  source = "./modules/eks"

  cluster_name = var.cluster_name
  cluster_version = var.cluster_version
  vpc_id = module.vpc.vpc_id
  subnet_ids = module.vpc.pvt_subnet
  node_groups = var.node_groups
}