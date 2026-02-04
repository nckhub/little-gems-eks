variable "project_name" {
  description = "Project name prefix"
}

variable "vpc_cidr" {
  description = "VPC CIDR"
}

variable "public_subnets" {
  type        = list(string)
  description = "Public subnet CIDRs"
}

variable "private_subnets" {
  type        = list(string)
  description = "Private subnet CIDRs"
}

variable "azs" {
  type        = list(string)
  description = "Availability Zones"
}
