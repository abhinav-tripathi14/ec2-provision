terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
#test 

provider "aws" {
  region = "ap-south-1"
}


resource "aws_instance" "app" {
  ami           = "ami-0011550b539717e2a"
  instance_type = "t3.micro" 
  tags = {
    Owner       = "platform-team"
    Environment = "dev"
    CostCenter  = "CC-1024"
  }
}

resource "aws_instance" "web" {
  ami           = "ami-0011550b539717e2a"
  instance_type = "m5.4xlarge" 

  tags = {
    Owner = "platform-team"
  }
}

variable "vpc_id" {
  description = "VPC ID for the security group"
  type        = string
  default     = "vpc-08f6a1b7a1e43f2e5"
}

resource "aws_network_acl" "bar" {
  vpc_id = var.vpc_id
}

/*resource "aws_network_acl_rule" "bar" {
  network_acl_id = aws_network_acl.bar.id
  rule_number    = 200
  egress         = false
  protocol       = "tcp"
  rule_action    = "allow"
  cidr_block     = aws_vpc.foo.cidr_block
  from_port      = 22
  to_port        = 22
}*/


resource "aws_security_group" "demo" {
  name        = "demo-ssh-security-group"
  description = "Security group for Sentinel testing"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH access"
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
}
