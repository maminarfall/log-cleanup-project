variable "region" {
  default = "us-east-1"
}

variable "key_name" {
  description = "Name of your existing EC2 key pair"
  type        = string
}

variable "my_ip" {
  description = "Your public IP in CIDR form, e.g. 1.2.3.4/32 (for SSH)"
  type        = string
}
