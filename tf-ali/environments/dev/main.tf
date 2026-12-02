# ============================================================================
# DEV 环境（马来西亚柔佛 ap-southeast-8b，单可用区）
#   - VPC 不托管：已存在，由 var.vpc_id + data 源只读引用（dev/prod 共用）
#   - VSwitch(vsw01) / SG / ECS 由 Terraform 创建
# ============================================================================

module "network" {
  source = "../../modules/network"

  environment       = var.environment
  vpc_id            = var.vpc_id
  vpc_name          = var.vpc_name
  vpc_cidr          = var.vpc_cidr
  region            = var.region
  availability_zone = var.availability_zone
  vswitches         = var.vswitches
}

# ---------- Compute module ----------
module "compute" {
  source = "../../modules/compute"

  environment        = var.environment
  region             = var.region
  availability_zone  = var.availability_zone
  vpc_id             = var.vpc_id
  vpc_cidr           = var.vpc_cidr
  vswitch_ids        = module.network.vswitch_ids
  ecs_login_password = var.ecs_login_password
  ecs_instances      = var.ecs_instances
  common_tags        = var.common_tags

  depends_on = [module.network]
}
