resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"
  tags = {
    Name = "main_vpc"
  }
}

resource "aws_subnet" "pvt_subnet" {
  count = length(var.pvt_subnet_cidr)
  vpc_id = aws_vpc.main.id
  cidr_block = var.pvt_subnet_cidr[count.index]
  availability_zone = var.availability_zones[count.index]
  tags = {
    Name = "pvt_subnet"
  }
}

resource "aws_subnet" "pub_subnet" {
  count = length(var.pub_subnet_cidr)
  vpc_id = aws_vpc.main.id
  cidr_block = var.pub_subnet_cidr[count.index]
  availability_zone = var.availability_zones[count.index]

  map_public_ip_on_launch = true

  tags = {
    Name = "pub_subnet"
  }
}

resource "aws_internet_gateway" "IGW" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "IGW"
  }
}

resource "aws_route_table" "public_RT" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.IGW.id
  }
  tags = {
    Name = "public_RT"
  }
}

resource "aws_route_table" "private_RT" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "public_RT"
  }
}

resource "aws_route_table_association" "public_RT" {
  count = length(var.pub_subnet_cidr)
  subnet_id = aws_subnet.pub_subnet[count.index].id
  route_table_id = aws_route_table.public_RT.id
}

