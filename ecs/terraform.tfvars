project = "mlops-poc"
env     = "dev"

aws_region = "us-east-1"

tf_state_bucket   = "thurman-mlops-tfstate-us-east-1"
network_state_key = "network/terraform.tfstate"
alb_state_key     = "alb/terraform.tfstate"

product_service_image = "080967118593.dkr.ecr.us-east-1.amazonaws.com/product-service:prod-20260129-1852"

product_service_desired_count = 0
product_service_cpu           = 512
product_service_memory        = 1024
product_service_port          = 5050

product_service_env = {
  SPRING_PROFILES_ACTIVE      = "aws"
  SPRING_DATASOURCE_URL       = "jdbc:postgresql://mlops-poc-dev-postgres.cepc6knnxbcb.us-east-1.rds.amazonaws.com:5432/jfs"
  SPRING_DATASOURCE_USERNAME  = "postgres"
}

