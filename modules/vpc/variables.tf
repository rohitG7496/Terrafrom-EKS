variable "cidr_block" {
    description = "CIDR block for VPC"
    type = string
}

variable "availability_zones" {
    description = "AZ"
    type = list(string)
}

variable "pvt_subnet_cidr" {
    description = "cidr block for pvt_subnet"
    type = list(string)
}

variable "pub_subnet_cidr" {
    description = "cidr block for pub_subnet"
    type = list(string)
}