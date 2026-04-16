resource "aws_vpc" "vpc_Ihsan_Bachtiar" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "VPC_Ihsan_Bachtiar"
  }
}

resource "aws_subnet" "public_subnet_Ihsan_Bachtiar" {
  vpc_id                  = aws_vpc.vpc_Ihsan_Bachtiar.id
  cidr_block              = "10.0.0.0/24"
  availability_zone       = "us-west-2a"
  map_public_ip_on_launch = true

  tags = {
    Name = "Public_Subnet_Ihsan_Bachtiar"
  }
}

resource "aws_internet_gateway" "igw_Ihsan_Bachtiar" {
  vpc_id = aws_vpc.vpc_Ihsan_Bachtiar.id

  tags = {
    Name = "IGW_Ihsan_Bachtiar"
  }
}

resource "aws_route_table" "router_Ihsan_Bachtiar" {
  vpc_id = aws_vpc.vpc_Ihsan_Bachtiar.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_Ihsan_Bachtiar.id
  }

  tags = {
    Name = "Router_Ihsan_Bachtiar"
  }
}

resource "aws_route_table_association" "rta_Ihsan_Bachtiar" {
  subnet_id      = aws_subnet.public_subnet_Ihsan_Bachtiar.id
  route_table_id = aws_route_table.router_Ihsan_Bachtiar.id
}