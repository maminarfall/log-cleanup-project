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

# TODO: look up the latest Ubuntu and RHEL AMIs with data "aws_ami" blocks

module "ubuntu_server" {
  source        = "./modules/linux_server"
  name          = "log-cleanup-ubuntu"
  ami_id        = "TODO-ubuntu-ami"
  key_name      = var.key_name
  my_ip         = var.my_ip
}

module "rhel_server" {
  source        = "./modules/linux_server"
  name          = "log-cleanup-rhel"
  ami_id        = "TODO-rhel-ami"
  key_name      = var.key_name
  my_ip         = var.my_ip
}
