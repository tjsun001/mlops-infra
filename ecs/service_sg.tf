resource "aws_security_group" "product_service" {
  name        = "${var.project}-${var.env}-product-svc-sg"
  description = "Allow ALB to reach product-service on 5050"
  vpc_id      = local.vpc_id

  ingress {
    description     = "5050 from ALB SG"
    from_port       = 5050
    to_port         = 5050
    protocol        = "tcp"
    security_groups = [local.alb_sg_id]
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
    Layer   = "ecs"
    Managed = "terraform"
  }
}

output "product_service_sg_id" {
  value = aws_security_group.product_service.id
}
