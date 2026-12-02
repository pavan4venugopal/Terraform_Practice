provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "Hercules" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = "t3.micro"

  tags = {    Name = "Hercules"
  }
}

resource "aws_s3_bucket" "tylerKnowsIt6777" {
  bucket = "tylerknowsit6777"
}


resource "aws_vpc" "Casino" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = { Name = "Casino"
  }
}

resource "aws_security_group" "heidi" {
  name        = "heidi"
  description = "Allow TL inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.Casino.id

  tags = {
    Name = "heidi"
  }
}