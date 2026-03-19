resource "aws_ecs_task_definition" "product" {
  family                   = "${var.project}-${var.env}-product-service"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = var.product_service_cpu
  memory                   = var.product_service_memory

  execution_role_arn = aws_iam_role.task_execution.arn
  task_role_arn      = aws_iam_role.task.arn

  container_definitions = jsonencode([
    {
      name      = "product-service"
      image     = var.product_service_image
      essential = true

      portMappings = [
        {
          containerPort = var.product_service_port
          protocol      = "tcp"
        }
      ]

      environment = [
        for k, v in var.product_service_env : { name = k, value = v }
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-region        = var.aws_region
          awslogs-group         = aws_cloudwatch_log_group.ecs.name
          awslogs-stream-prefix = "product-service"
        }
      }
    }
  ])
}
