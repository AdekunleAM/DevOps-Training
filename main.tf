provider "aws" {
region = "us-east-2"
access_key = "YOUR-ACCESS-KEY"
secret_key = "YOUR-SECRET-KEY"
}
resource "aws_s3_bucket" "cloudi_bucket" {
bucket = "kunle-demo-bucket"
}


#Create EC2 instance


data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "kunle_terraform" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  tags = {
    Name = "kunle-terraform-ec2-instance"
  }
}

#Create a VPC

resource "aws_vpc" "kunle-terraform-vpc" {
  cidr_block           = "10.0.0.0/16"

  tags = {
    Name = "terraform-vpc"
  }
}
