provider "aws" {
  region = "us-west-2"
}

resource "aws_security_group" "sg_Ihsan_Bachtiar" {
  name        = "sg_Ihsan_Bachtiar"
  description = "Allow limited inbound external traffic"
  vpc_id      = aws_vpc.vpc_Ihsan_Bachtiar.id

  ingress {
    protocol    = "tcp"
    from_port   = 22
    to_port     = 22
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol    = "tcp"
    from_port   = 8080
    to_port     = 8080
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Security_Group_Ihsan_Bachtiar"
  }
}

resource "tls_private_key" "rsa" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "private_key_Ihsan_Bachtiar" {
  filename = "keyPair_Ihsan_Bachtiar.pem"
  content  = tls_private_key.rsa.private_key_pem
}

resource "aws_key_pair" "key_pair_Ihsan_Bachtiar" {
  key_name   = "keyPair_Ihsan_Bachtiar"
  public_key = tls_private_key.rsa.public_key_openssh
}

resource "aws_instance" "ec2_Ihsan_Bachtiar" {
  ami                    = "ami-0b75f821522bcff85"
  instance_type          = "t3.micro" 
  key_name               = aws_key_pair.key_pair_Ihsan_Bachtiar.key_name
  subnet_id              = aws_subnet.public_subnet_Ihsan_Bachtiar.id
  vpc_security_group_ids = [aws_security_group.sg_Ihsan_Bachtiar.id]
  user_data              = file("scriptku.sh")

  tags = {
    Name = "EC2_Instance_Ihsan_Bachtiar"
  }
}

output "ec2_public_ip" {
  value = aws_instance.ec2_Ihsan_Bachtiar.public_ip
}