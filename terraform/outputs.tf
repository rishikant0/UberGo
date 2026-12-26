output "vpc_id" {
  description = "UberGo VPC ID"
  value       = aws_vpc.ubergo_vpc.id
}

output "public_subnet_id" {
  description = "Public subnet ID"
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

output "ubargo_vpc_id" {
  description = "UberGo VPC ID from the incoming infrastructure"
  value       = aws_vpc.ubargo.id
}

output "public_subnet_ids" {
  description = "UberGo public subnet IDs"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "UberGo private subnet IDs"
  value       = aws_subnet.private[*].id
}

output "availability_zones" {
  description = "Availability zones used by UberGo"
  value       = local.availability_zones
}

output "nat_gateway_id" {
  description = "UberGo NAT Gateway ID"
  value       = aws_nat_gateway.ubargo.id
}

output "jenkins_instance_id" {
  description = "Jenkins EC2 instance ID"
  value       = aws_instance.jenkins.id
}

output "jenkins_public_ip" {
  description = "Jenkins EC2 public IP"
  value       = aws_instance.jenkins.public_ip
}

output "sonarqube_instance_id" {
  description = "SonarQube EC2 instance ID"
  value       = aws_instance.sonarqube.id
}

output "sonarqube_public_ip" {
  description = "SonarQube EC2 public IP"
  value       = aws_instance.sonarqube.public_ip
}
