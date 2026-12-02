variable "name" { type = string }
variable "ami_id" { type = string }
variable "key_name" { type = string }
variable "my_ip" { type = string }
variable "instance_type" { default = "t3.micro" }

# TODO: security group that allows SSH (port 22) only from var.my_ip
resource "aws_security_group" "this" {
  name = "${var.name}-sg"
  # TODO: ingress for port 22 from var.my_ip
  # TODO: egress to anywhere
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
