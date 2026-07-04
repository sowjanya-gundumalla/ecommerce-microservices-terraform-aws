output "public_ip" {
  value = aws_instance.ecommerce_ec2.public_ip
}

output "frontend_url" {
  value = "http://${aws_instance.ecommerce_ec2.public_ip}:3000"
}
