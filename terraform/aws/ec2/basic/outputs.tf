output "instance_id" {
  value = aws_instance.this.id
}

output "public_ip" {
  value = aws_instance.this.public_ip
}

output "ssh_private_key_pem" {
  value     = tls_private_key.this.private_key_pem
  sensitive = true
}

output "ssh_command" {
  value = "ssh ubuntu@${aws_instance.this.public_ip}"
}
