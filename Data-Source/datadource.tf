data "aws_vpc" "Data-Source" {
  id = "vpc-XXXXXXXXXX"
}

resource "aws_internet_gateway" "Data-Source_IGW" {
  vpc_id = data.aws_vpc.Data-Source.id

  tags = {
    Name = "Data-Source_IGW"
  }
}

resource "aws_subnet" "Data-Source-Subnet" {
  vpc_id     = data.aws_vpc.Data-Source.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "Data-Source-Subnet"
  }
}

resource "aws_route_table" "Data-Source-RT" {
  vpc_id = data.aws_vpc.Data-Source.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.Data-Source_IGW.id
  }
  tags = {
    Name = "Data-Source-RT"
  }
}

resource "aws_route_table_association" "Data-Source-RTA" {
  subnet_id      = aws_subnet.Data-Source-Subnet.id
  route_table_id = aws_route_table.Data-Source-RT.id
}

resource "aws_security_group" "Data-Source-all" {
  name        = "Data-Source-all"
  description = "Allow all inbound traffic and all outbound traffic"
  vpc_id      = data.aws_vpc.Data-Source.id

  tags = {
    Name = "Data-Source-all"
  }

  ingress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}
