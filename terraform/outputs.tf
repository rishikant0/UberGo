output "vpc_id" {
  description = "UberGo VPC ID"
  value       = aws_vpc.ubergo_vpc.id
}

output "public_subnet_id" {
  description = "UberGo public subnet ID"
  value       = aws_subnet.public_subnet.id
}

output "security_group_id" {
  description = "UberGo security group ID"
  value       = aws_security_group.ubergo_sg.id
}

output "ec2_instance_id" {
  description = "UberGo EC2 instance ID"
  value       = aws_instance.ubergo_ec2.id
}

output "ec2_public_ip" {
  description = "UberGo EC2 public IP"
  value       = aws_instance.ubergo_ec2.public_ip
}
