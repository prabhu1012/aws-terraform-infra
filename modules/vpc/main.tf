resource "aws_vpc" "this" {           # colony ki boundary
  cidr_block           = var.vpc_cidr # var. = variables.tf se value lo
  enable_dns_support   = true         # VPC ke andar DNS chale
  enable_dns_hostnames = true         # servers ko DNS naam mile, EKS ko chahiye

  tags = {
    Name = "${var.name}-vpc" # ${ } = text ke beech value: "dev-vpc"
  }
}

resource "aws_internet_gateway" "this" { # main gate
  vpc_id = aws_vpc.this.id               # is VPC par lagao (wahi reference)

  tags = {
    Name = "${var.name}-igw"
  }
}

resource "aws_subnet" "public" {
  count = length(var.public_subnet_cidrs) # list mein 2 CIDR = 2 subnet banenge

  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnet_cidrs[count.index] # pehli baar [0], phir [1]
  availability_zone       = var.azs[count.index]                 # har subnet alag AZ mein
  map_public_ip_on_launch = true                                 # yahan ke server ko public IP mile

  tags = {
    Name = "${var.name}-public-${count.index + 1}" # dev-public-1, dev-public-2
  }
}

resource "aws_subnet" "private" {
  count = length(var.private_subnet_cidrs)

  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = var.azs[count.index] # public IP wali line nahi, isliye private IP hi

  tags = {
    Name = "${var.name}-private-${count.index + 1}"
  }
}

resource "aws_route_table" "public" { # raaste ka board
  vpc_id = aws_vpc.this.id
  tags   = { Name = "${var.name}-public-rt" }
}

resource "aws_route" "public_internet" { # board par raasta likha
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"                  # internet par jaana ho
  gateway_id             = aws_internet_gateway.this.id # to IG se jao
}

resource "aws_route_table_association" "public" { # board subnet par lagaya
  count          = length(aws_subnet.public)      # 2 subnet = 2 baar
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private" { # internet ka raasta nahi = private
  vpc_id = aws_vpc.this.id
  tags   = { Name = "${var.name}-private-rt" }
}

resource "aws_route_table_association" "private" {
  count          = length(aws_subnet.private)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
}