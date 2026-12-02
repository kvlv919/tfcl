# ============================================================================
# PROD 环境（马来西亚柔佛 ap-southeast-8b）
#   - VPC / VSwitch 都与 dev 共用同一个（vpc-01-ma / vsw01），只通过 data 源读取
#   - 本环境只创建 SG + ECS（10.10.10.12）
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
