#!/usr/bin/env bash
set -euo pipefail

export AWS_REGION="us-east-1"
export CLUSTER="mlops-poc-dev-ecs-cluster"

export PG_SERVICE="mlops-poc-dev-postgres-service"
export PRODUCT_SERVICE="mlops-poc-dev-product-service"

echo "=== Stop product-service ==="
aws ecs update-service \
  --region "$AWS_REGION" \
  --cluster "$CLUSTER" \
  --service "$PRODUCT_SERVICE" \
  --desired-count 0 >/dev/null

echo "=== Stop Postgres ==="
aws ecs update-service \
  --region "$AWS_REGION" \
  --cluster "$CLUSTER" \
  --service "$PG_SERVICE" \
  --desired-count 0 >/dev/null

echo "=== Stack stopped ==="
