
locals {
  vpc_id             = data.terraform_remote_state.network.outputs.vpc_id
  private_subnet_ids = data.terraform_remote_state.network.outputs.private_subnet_ids
}

data "aws_vpc" "this" {
  id = local.vpc_id
}

resource "aws_security_group" "efs" {
  name        = "${var.project}-${var.env}-efs-sg"
  description = "Allow NFS (2049) within VPC to EFS"
  vpc_id      = local.vpc_id

  ingress {
    description = "NFS from VPC"
    from_port   = 2049
    to_port     = 2049
    protocol    = "tcp"
    cidr_blocks = [data.aws_vpc.this.cidr_block]
  }

  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Project = var.project
    Env     = var.env
    Name    = "${var.project}-${var.env}-efs-sg"
  }
}

resource "aws_efs_file_system" "postgres" {
  encrypted = true

  tags = {
    Project = var.project
    Env     = var.env
    Name    = "${var.project}-${var.env}-postgres-efs"
  }
}

resource "aws_efs_mount_target" "private" {
  for_each        = toset(local.private_subnet_ids)
  file_system_id  = aws_efs_file_system.postgres.id
  subnet_id       = each.value
  security_groups = [aws_security_group.efs.id]
}
