variable "aws_region" {
  description = "AWS region for UberGo infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name prefix used for UberGo AWS resources"
  type        = string
  default     = "ubergo"
}

variable "vpc_cidr" {
  description = "CIDR block for the UberGo VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the single public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type for the UberGo host"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing EC2 key pair name"
  type        = string
  default     = "ubergo-key"
}

variable "my_ip" {
  description = "Trusted IPv4 CIDR allowed to connect to SSH"
  type        = string
  default     = "223.191.69.121/32"
}
