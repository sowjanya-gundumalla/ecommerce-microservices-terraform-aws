provider "aws" {
  region = var.region
}

# VPC
resource "aws_vpc" "ecommerce_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = { Name = "ecommerce-vpc" }
}

# Internet Gateway
resource "aws_internet_gateway" "ecommerce_igw" {
  vpc_id = aws_vpc.ecommerce_vpc.id
  tags   = { Name = "ecommerce-igw" }
}

# Public Subnet
resource "aws_subnet" "ecommerce_public_subnet" {
  vpc_id                  = aws_vpc.ecommerce_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true
  tags                    = { Name = "ecommerce-public-subnet" }
}

# Route Table
resource "aws_route_table" "ecommerce_rt" {
  vpc_id = aws_vpc.ecommerce_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ecommerce_igw.id
  }
  tags = { Name = "ecommerce-rt" }
}

# Route Table Association
resource "aws_route_table_association" "ecommerce_rta" {
  subnet_id      = aws_subnet.ecommerce_public_subnet.id
  route_table_id = aws_route_table.ecommerce_rt.id
}

# Security Group
resource "aws_security_group" "ecommerce_sg" {
  name        = "ecommerce-sg"
  description = "Allow frontend and backend service ports"
  vpc_id      = aws_vpc.ecommerce_vpc.id

  ingress {
    description = "Frontend"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Backend Services"
    from_port   = 3001
    to_port     = 3004
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "ecommerce-sg" }
}

# EC2 Instance
resource "aws_instance" "ecommerce_ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.ecommerce_public_subnet.id
  vpc_security_group_ids = [aws_security_group.ecommerce_sg.id]
  key_name               = var.key_name
  user_data              = file("user-data.sh")

  tags = { Name = "ecommerce-server" }
}
