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
# VSwitch：只读引用已有 VSwitch，不创建
#   用 data.alicloud_vswitches 读取，不托管生命周期
# ----------------------------------------------------------------------------
data "alicloud_vswitches" "this" {
  vpc_id = var.vpc_id
  ids    = var.existing_vswitch_ids
}
