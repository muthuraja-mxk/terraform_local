provider "aws" {
  region              = var.aws_region
  allowed_account_ids = [var.aws_account_id]
}

# Read-only lookups: these existing resources are not created or modified.
data "aws_vpc" "existing" {
  id = var.vpc_id
}

data "aws_subnet" "existing" {
  id = var.subnet_id
}

data "aws_security_group" "existing" {
  id = var.security_group_id
}

data "aws_route_table" "public" {
  route_table_id = var.public_route_table_id
}

data "aws_route_table" "private" {
  route_table_id = var.private_route_table_id
}

data "aws_internet_gateway" "existing" {
  internet_gateway_id = var.internet_gateway_id
}
