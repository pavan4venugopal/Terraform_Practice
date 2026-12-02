provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "fight_club" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = "t3.micro"

  tags = {
    Name = "HelloWorld"
  }
}
