resource "aws_ecs_service" "product" {
  name                              = "${var.project}-${var.env}-product-service"
  cluster                           = aws_ecs_cluster.this.id
  task_definition                   = aws_ecs_task_definition.product.arn
  desired_count                     = var.product_service_desired_count
  launch_type                       = "FARGATE"
  health_check_grace_period_seconds = 180


  network_configuration {
    subnets          = local.private_subnet_ids
    security_groups  = [aws_security_group.product_service.id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = local.alb_target_group_arn
    container_name   = "product-service"
    container_port   = var.product_service_port
  }

  deployment_minimum_healthy_percent = 50
  deployment_maximum_percent         = 200
}

output "product_service_name" {
  value = aws_ecs_service.product.name
}
