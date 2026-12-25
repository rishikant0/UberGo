
variable "aws_region" {
  description = "AWS region for UberGo infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "ubergo"
  type        = string
  default     = "ubergo"
}

variable "vpc_cidr" {
  description = "VPC network CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}


variable "my_ip" {
  description = "My public IP address for SSH access"
  type        = string
  default     = "223.191.69.121/32"
}