locals {
  vpc_id             = data.terraform_remote_state.network.outputs.vpc_id
  private_subnet_ids = data.terraform_remote_state.network.outputs.private_subnet_ids
  public_subnet_ids  = data.terraform_remote_state.network.outputs.public_subnet_ids

  # These outputs must exist in infra/alb outputs.tf
  alb_sg_id            = data.terraform_remote_state.alb.outputs.alb_sg_id
  alb_target_group_arn = data.terraform_remote_state.alb.outputs.target_group_arn

}

