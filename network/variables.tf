variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}

variable "project_name" {
  type        = string
  description = "Project name used for resource naming"
  default     = "mlops-poc"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr_a" {
  type        = string
  description = "Public subnet CIDR in AZ A"
  default     = "10.0.1.0/24"
}

variable "public_subnet_cidr_b" {
  type        = string
  description = "Public subnet CIDR in AZ B"
  default     = "10.0.2.0/24"
}

variable "private_subnet_cidr_a" {
  type        = string
  description = "Private subnet CIDR in AZ A"
  default     = "10.0.11.0/24"
}

variable "private_subnet_cidr_b" {
  type        = string
  description = "Private subnet CIDR in AZ B"
  default     = "10.0.12.0/24"
}

variable "enable_nat" {
  type        = bool
  description = "Enable NAT gateway for private subnet internet egress (costs money)."
  default     = false
}

variable "extra_tags" {
  type        = map(string)
  description = "Extra tags to apply to resources"
  default     = {}
}

