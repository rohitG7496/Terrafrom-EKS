output "vpc_id" {
  description = "VPC ID"
  value = aws_vpc.main.id
}

output "pvt_subnet" {
  description = "Pvt Subnet Id"
  value = aws_subnet.pvt_subnet[*].id
}

output "pub_subnet" {
  description = "Pub Subnet Id"
  value = aws_subnet.pub_subnet[*].id
}