#!/usr/bin/env bash
set -euo pipefail

export ALB_DNS="mlops-poc-dev-alb-1089083378.us-east-1.elb.amazonaws.com"

curl -i "http://$ALB_DNS/actuator/health"