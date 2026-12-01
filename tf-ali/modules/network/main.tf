locals {
  common_tags = {
    ManagedBy = "terraform"
    Env       = var.environment
    Host      = "vm-tf"
  }
}

data "alicloud_vpcs" "vpclist" {
  ids = [var.vpc_id]
}

resource "alicloud_vswitch" "vsw" {
  for_each = var.vswitches

  vpc_id     = data.alicloud_vpcs.vpclist.vpcs[0].id
  cidr_block = each.value.cidr_block
  zone_id    = each.value.zone_id

  tags = merge(local.common_tags, {
    Name = each.key
  })
}
