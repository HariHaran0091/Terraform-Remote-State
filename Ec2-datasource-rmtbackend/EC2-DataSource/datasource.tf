data "aws_vpc" "terraform-aws-testing" {
  id = "vpc-XXXXXXXXXXXXXXXX"
}

data "aws_subnet" "Terraform_Public_Subnet1-testing" {
  id = "subnet-YYYYYYYYYYYYYYYYY"
}

data "aws_security_group" "allow_all" {
  id = "sg-PPPPPPPPPPPPPPPPPP"
}
