output "vpc_id" {
  value = var.vpc_id
}

output "vswitch_id" {
  # 取第一个（也是唯一一个）VSwitch 的 ID
  value = data.alicloud_vswitches.this.ids[0]
}

output "vswitch_ids" {
  # 保持 map 结构，和之前 resource 版本的输出兼容
  value = { for k, _ in var.vswitches : k => data.alicloud_vswitches.this.ids[0] }
}
