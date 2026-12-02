variable "name" { type = string }
variable "ami_id" { type = string }
variable "key_name" { type = string }
variable "my_ip" { type = string }
variable "instance_type" { default = "t3.micro" }

resource "aws_security_group" "this" {
  name = "${var.name}-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "this" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.this.id]

  tags = {
    Name    = var.name
    Project = "log-cleanup"
  }
}

output "public_ip" {
  value = aws_instance.this.public_ip
}
