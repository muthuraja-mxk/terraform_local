output "instance_id" {
  description = "Created EC2 instance ID"
  value       = module.ec2.instance_id
}

output "public_ip" {
  description = "Public IPv4 address, if assigned"
  value       = module.ec2.public_ip
}

output "public_dns" {
  description = "Public DNS name, if assigned"
  value       = module.ec2.public_dns
}

output "key_name" {
  description = "Existing key pair attached to the instance"
  value       = module.ec2.key_name
}
