terraform {
  required_providers {
    alicloud = {
      source  = "aliyun/alicloud"
      version = "~> 2.4"
    }
  }
}

# ----------------------------------------------------------------------------
# VPC：只读引用，不托管（dev / prod 都指向同一个 vpc-01-ma）
#   data 源起两个作用：① 校验 ID 与名称一致，写错立即报错；② 输出 cidr 等属性
# ----------------------------------------------------------------------------
data "alicloud_vpcs" "this" {
  ids        = [var.vpc_id]
  name_regex = "^${var.vpc_name}$"
}

# ----------------------------------------------------------------------------
# VSwitch：每个环境一个，全部落在同一个 AZ
# ----------------------------------------------------------------------------
resource "alicloud_vswitch" "this" {
  for_each = var.vswitches

  vswitch_name = each.value.vswitch_name
  cidr_block   = each.value.cidr_block
  vpc_id       = var.vpc_id
  zone_id      = var.availability_zone

  # 单人测试：允许 TF 删除/重建；上生产改为 true
  lifecycle {
    prevent_destroy = false
  }
}
