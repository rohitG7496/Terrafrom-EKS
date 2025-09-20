variable "region" {
  description = "region for eks cluster"
  default = "us-east-1"
  type = string
}

variable "vpc_cidr" {
  description = "CIDR range for vpc"
  type = string
  default = "10.0.0.0/16"
}

variable "private_subnet_cidr" {
  description = "private subnet cidr range"
  type = list(string)
  default = [ "10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24" ]
}

variable "public_subnet_cidr" {
    description = "public subneet cidr range"
    type = list(string)
    default = [ "10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24" ]
}

variable "availability_zone" {
  description = "AZ"
  type = list(string)
  default = [ "us-east-1a", "us-east-1b","us-east-1c" ]
} 

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "my-eks-cluster"
}

variable "cluster_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.29"
}

variable "node_groups" {
  description = "EKS node group config"
  type = map(object({
    instance_types = list(string)
    capacity_type = string
    scaling_config= object({
      desired_size = number
      max_size = number
      min_size = number
    })
  }))
  default = {
    general = {
      instance_types = ["t3.medium"]
      capacity_type  = "ON_DEMAND"
      scaling_config = {
        desired_size = 1
        max_size     = 2
        min_size     = 1
      }
    }
  }
}