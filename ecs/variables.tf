variable "project" {
  type = string
}

variable "env" {
  type = string
}

variable "aws_region" {
  type    = string
  default = "us-east-1"
}

/*
These must match whatever bucket/key you used for your other layers.
If you used the same bucket with different keys per layer, keep that pattern.
*/
variable "tf_state_bucket" {
  type = string
}

variable "network_state_key" {
  type = string
}

variable "alb_state_key" {
  type = string
}


variable "product_service_image" {
  type = string
}

variable "product_service_desired_count" {
  type    = number
  default = 1
}

variable "product_service_cpu" {
  type    = number
  default = 512
}

variable "product_service_memory" {
  type    = number
  default = 1024
}

variable "product_service_port" {
  type    = number
  default = 5050
}

variable "product_service_env" {
  type    = map(string)
  default = {}
}
