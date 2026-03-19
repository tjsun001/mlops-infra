data "aws_caller_identity" "current" {}

data "aws_iam_policy_document" "ecs_task_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ecs-tasks.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

# --- Execution Role (ECR pull + CloudWatch logs) ---
resource "aws_iam_role" "task_execution" {
  name               = "${var.project}-${var.env}-ecs-task-exec-role"
  assume_role_policy = data.aws_iam_policy_document.ecs_task_assume_role.json

  tags = {
    Project = var.project
    Env     = var.env
    Layer   = "ecs"
    Managed = "terraform"
  }
}

resource "aws_iam_role_policy_attachment" "task_execution_managed" {
  role       = aws_iam_role.task_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# --- Task Role (for your application AWS calls; attach permissions later) ---
resource "aws_iam_role" "task" {
  name               = "${var.project}-${var.env}-ecs-task-role"
  assume_role_policy = data.aws_iam_policy_document.ecs_task_assume_role.json

  tags = {
    Project = var.project
    Env     = var.env
    Layer   = "ecs"
    Managed = "terraform"
  }
}

output "ecs_task_execution_role_arn" {
  value = aws_iam_role.task_execution.arn
}

output "ecs_task_role_arn" {
  value = aws_iam_role.task.arn
}
