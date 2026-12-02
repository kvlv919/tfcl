# 引用已有 VPC（不托管，只读取）
data "alicloud_vpcs" "vpclist" {
  ids = [var.vpc_id]
}

module "network" {
  source = "../../modules/network"

  environment    = var.environment
  vpc_id         = var.vpc_id
  vpc_name       = var.vpc_name
  available_zone = var.available_zone
  vswitches      = var.vswitches
}

# 调用 compute module 建 ECS
module "compute" {
  source = "../../modules/compute"

  environment        = var.environment
  vpc_id             = var.vpc_id
  vswitch_ids        = module.network.vswitch_ids
  security_group_ids = [alicloud_security_group.prod.id]
  ecs_instances      = var.ecs_instances
  common_tags        = var.common_tags
}
