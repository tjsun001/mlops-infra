terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Pull VPC + private subnets from your existing network remote state
data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = var.tf_state_bucket
    key    = var.network_state_key
    region = var.aws_region
  }
}

locals {
  vpc_id             = data.terraform_remote_state.network.outputs.vpc_id
  private_subnet_ids = data.terraform_remote_state.network.outputs.private_subnet_ids
}

# Lookup the existing product-service task security group by name (avoid hardcoding IDs)
data "aws_security_group" "product_service" {
  filter {
    name   = "group-name"
    values = ["${var.project}-${var.env}-product-svc-sg"]
  }
  vpc_id = local.vpc_id
}

# IMPORTANT: The DB is already attached to an existing DB subnet group.
# We reference it instead of trying to create/rename it (which forces replacement).
data "aws_db_subnet_group" "existing" {
  name = "mlops-poc-dev-db-subnets"
}

resource "aws_security_group" "rds" {
  name        = "${var.project}-${var.env}-rds-sg"
  description = "Allow Postgres from product-service tasks"
  vpc_id      = local.vpc_id

  ingress {
    description     = "Postgres from product-service SG"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [data.aws_security_group.product_service.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.project}-${var.env}-rds-sg"
    Project = var.project
    Env     = var.env
  }
}

resource "aws_db_instance" "postgres" {
  identifier = "${var.project}-${var.env}-postgres"

  engine         = "postgres"
  engine_version = var.engine_version

  instance_class    = var.instance_class
  allocated_storage = var.allocated_storage_gb

  # Match existing to avoid drift
  storage_type = "gp3"

  # Reference existing subnet group (do not manage it)
  db_subnet_group_name = data.aws_db_subnet_group.existing.name

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  # This is the key functional change: attach the SG that allows ECS -> RDS 5432
  vpc_security_group_ids = [aws_security_group.rds.id]

  publicly_accessible = false
  multi_az            = false

  deletion_protection      = false
  skip_final_snapshot      = true
  backup_retention_period  = 1

  tags = {
    Name    = "${var.project}-${var.env}-postgres"
    Project = var.project
    Env     = var.env
  }
}
