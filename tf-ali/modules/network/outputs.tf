output "vpc_id" {
  description = "VPC ID from data source"
  value       = data.alicloud_vpcs.vpclist.vpcs[0].id
}

output "vswitch_ids" {
  description = "Map of VSwitch names to IDs"
  value       = { for k, v in alicloud_vswitch.vsw : k => v.id }
}

output "vswitch_cidrs" {
  description = "Map of VSwitch names to CIDRs"
  value       = { for k, v in alicloud_vswitch.vsw : k => v.cidr_block }
}

output "vswitch_map" {
  description = "Map of vswitch keys to full resource objects"
  value       = alicloud_vswitch.vsw
}
