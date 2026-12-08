output "instance_id" {
  value = aws_instance.this[0].id
}

output "public_ip" {
  value = aws_instance.this[0].public_ip
}

output "public_dns" {
  value = aws_instance.this[0].public_dns
}

output "key_name" {
  value = aws_instance.this[0].key_name
}
