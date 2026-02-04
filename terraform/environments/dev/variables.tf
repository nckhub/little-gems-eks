variable "project_name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "node_instance_type" {
  type = string
}

variable "azs" {
  type = list(string)
}

variable "aws_region" {
  type    = string
  default = "us-east-1"
}
