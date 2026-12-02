terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

data "aws_ami" "rhel" {
  most_recent = true
  owners      = ["309956199498"]
  filter {
    name   = "name"
    values = ["RHEL-9*_HVM-*-x86_64-*"]
  }
}

module "ubuntu_server" {
  source   = "./modules/linux_server"
  name     = "log-cleanup-ubuntu"
  ami_id   = data.aws_ami.ubuntu.id
  key_name = var.key_name
  my_ip    = var.my_ip
}

module "rhel_server" {
  source   = "./modules/linux_server"
  name     = "log-cleanup-rhel"
  ami_id   = data.aws_ami.rhel.id
  key_name = var.key_name
  my_ip    = var.my_ip
}
