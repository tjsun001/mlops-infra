resource "aws_lb_target_group" "product" {
  name        = "${var.project}-${var.env}-tg-5050"
  port        = 5050
  protocol    = "HTTP"
  vpc_id      = local.vpc_id
  target_type = "ip"

  health_check {
    enabled             = true
    path                = "/actuator/health"
    matcher             = "200-399"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 3
  }

  tags = {
    Name    = "${var.project}-${var.env}-tg-5050"
    Project = var.project
    Env     = var.env
  }
}

