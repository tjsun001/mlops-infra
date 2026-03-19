##############################
# VPC Endpoints (PrivateLink)
##############################

locals {
  # Private subnets where interface endpoints should live
  vpce_private_subnet_ids = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id,
  ]

  # Interface endpoints we want (add/remove services here)
  vpce_interface_services = toset([
    "ecr.api",
    "ecr.dkr",
    "logs",
    # Add this next (recommended for your current issue):
    # "sts",
  ])

  # Common tags for endpoints
  vpce_tags = merge(local.tags, {
    Component = "vpc-endpoints"
  })
}

# Security Group for Interface Endpoints (PrivateLink)
resource "aws_security_group" "vpc_endpoints" {
  name        = "${var.project_name}-vpce-sg"
  description = "Allow VPC resources to reach Interface Endpoints over 443"
  vpc_id      = aws_vpc.this.id

  ingress {
    description = "HTTPS from within VPC"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.vpce_tags, {
    Name = "${var.project_name}-vpce-sg"
  })
}

# Interface Endpoints (ECR API/DKR, CloudWatch Logs, STS, etc.)
resource "aws_vpc_endpoint" "interface" {
  for_each = local.vpce_interface_services

  vpc_id              = aws_vpc.this.id
  vpc_endpoint_type   = "Interface"
  service_name        = "com.amazonaws.${var.aws_region}.${each.value}"
  subnet_ids          = local.vpce_private_subnet_ids
  security_group_ids  = [aws_security_group.vpc_endpoints.id]
  private_dns_enabled = true

  tags = merge(local.vpce_tags, {
    Name = "${var.project_name}-vpce-${replace(each.value, ".", "-")}"
    Service = each.value
    Type    = "interface"
  })
}

# S3 Gateway Endpoint (ECR image layers are backed by S3)
resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.this.id
  vpc_endpoint_type = "Gateway"
  service_name      = "com.amazonaws.${var.aws_region}.s3"
  route_table_ids   = [aws_route_table.private.id]

  tags = merge(local.vpce_tags, {
    Name    = "${var.project_name}-vpce-s3"
    Service = "s3"
    Type    = "gateway"
  })
}

