resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/${var.project}-${var.env}"
  retention_in_days = 14

  tags = {
    Project = var.project
    Env     = var.env
    Layer   = "ecs"
    Managed = "terraform"
  }
}

output "ecs_log_group_name" {
  value = aws_cloudwatch_log_group.ecs.name
}
