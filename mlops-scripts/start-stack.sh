#!/usr/bin/env bash
set -euo pipefail

export AWS_REGION="us-east-1"
export CLUSTER="mlops-poc-dev-ecs-cluster"

export PG_SERVICE="mlops-poc-dev-postgres-service"
export PRODUCT_SERVICE="mlops-poc-dev-product-service"

echo "=== Start Postgres ==="
aws ecs update-service \
  --region "$AWS_REGION" \
  --cluster "$CLUSTER" \
  --service "$PG_SERVICE" \
  --desired-count 1 >/dev/null

aws ecs wait services-stable \
  --region "$AWS_REGION" \
  --cluster "$CLUSTER" \
  --services "$PG_SERVICE"

echo "=== Restart product-service ==="
aws ecs update-service \
  --region "$AWS_REGION" \
  --cluster "$CLUSTER" \
  --service "$PRODUCT_SERVICE" \
  --force-new-deployment >/dev/null

aws ecs wait services-stable \
  --region "$AWS_REGION" \
  --cluster "$CLUSTER" \
  --services "$PRODUCT_SERVICE"

echo "=== Stack started ==="
