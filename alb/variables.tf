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


# --- Remote state (S3) ---
variable "tf_state_bucket" {
  type = string
}

variable "network_state_key" {
  type = string
}

