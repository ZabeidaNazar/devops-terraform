terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {}

resource "aws_security_group" "main" {
    name        = "Week5-Task3"
    description = "Allow SSH and HTTP inbound traffic and all outbound traffic"

    ingress {
        description = "SSH from anywhere"
        cidr_blocks = ["0.0.0.0/0"]
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
    }

    ingress {
        description = "HTTP from anywhere"
        cidr_blocks   = ["0.0.0.0/0"]
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
    }

    ingress {
        description = "HTTPS from anywhere"
        cidr_blocks   = ["0.0.0.0/0"]
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
    }

    egress {
        cidr_blocks   = ["0.0.0.0/0"]
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
    }
}

resource "aws_instance" "vm" {
    ami = "ami-01ef747f983799d6f" # Debian 13
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.main.id]
    associate_public_ip_address = true

    tags = {
        Name = "Web server"
    }

    user_data = file("./configure.sh")

    key_name = aws_key_pair.ssh_access.key_name
}

output "public_ip" {
    value = aws_instance.vm.public_ip
    description = "Public IP of the web server"  
}

output "http_url" {
    value = "http://${aws_instance.vm.public_ip}"
}

output "https_url" {
    value = "https://${aws_instance.vm.public_ip}"
}

resource "aws_key_pair" "ssh_access" {
  key_name   = "vm-access"
  public_key = file("aws-ssh-key.pub")
}