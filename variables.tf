variable "aws_account_id" {
  description = "Expected AWS account ID; prevents applying to the wrong account"
  type        = string
}

variable "aws_region" {
  description = "AWS region containing the existing resources"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  type    = string
  default = "upfinzo"
}

variable "environment" {
  type    = string
  default = "production"
}

variable "ami_id" {
  description = "AMI ID in the selected AWS region"
  type        = string
}

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
}

variable "subnet_id" {
  description = "Existing public subnet ID for the EC2 instance"
  type        = string
}

variable "security_group_id" {
  description = "Existing security group ID"
  type        = string
}

variable "public_route_table_id" {
  description = "Existing public route table ID (read-only lookup)"
  type        = string
}

variable "private_route_table_id" {
  description = "Existing private route table ID (read-only lookup)"
  type        = string
}

variable "internet_gateway_id" {
  description = "Existing Internet Gateway ID (read-only lookup)"
  type        = string
}

variable "key_name" {
  description = "Existing EC2 key pair name; keep its matching private PEM file safe"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "root_volume_size" {
  description = "Root EBS volume size in GiB"
  type        = number
  default     = 8
}
