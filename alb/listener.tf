resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.this.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.product.arn

    forward {
      target_group {
        arn    = aws_lb_target_group.product.arn
        weight = 1
      }
    }
  }
}
