variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project" {
  type    = string
  default = "mlops-poc"
}

variable "env" {
  type    = string
  default = "dev"
}

# Remote state settings (match your network module state location)
variable "tf_state_bucket" {
  type = string
}

variable "network_state_key" {
  type = string
}

# RDS sizing (POC-friendly)
variable "instance_class" {
  type    = string
  default = "db.t4g.micro"
}

variable "engine_version" {
  type    = string
  default = "15.5"
}

variable "allocated_storage_gb" {
  type    = number
  default = 20
}

# Database name + credentials
variable "db_name" {
  type    = string
  default = "products"
}

variable "db_username" {
  type    = string
  default = "postgres"
}

variable "db_password" {
  type      = string
  sensitive = true
}
