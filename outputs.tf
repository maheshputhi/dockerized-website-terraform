
output "instance_public_ip" {
  description = "Public IP address of EC2"
  value       = aws_instance.website_server.public_ip
}

output "instance_public_dns" {
  description = "Public DNS of EC2"
  value       = aws_instance.website_server.public_dns
}

output "website_url" {
  description = "Website URL"
  value       = "http://${aws_instance.website_server.public_ip}"
}
