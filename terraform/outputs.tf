output "ubuntu_ip" {
  value = module.ubuntu_server.public_ip
}

output "rhel_ip" {
  value = module.rhel_server.public_ip
}
