output "vpc_id" {
  description = "VPC ID (passthrough)"
  value       = var.vpc_id
}

output "vswitch_ids" {
  description = "Map of logical name -> VSwitch ID"
  value       = { for k, v in alicloud_vswitch.this : k => v.id }
}

output "vswitch_id_list" {
  description = "List of all VSwitch IDs in this environment"
  value       = [for v in alicloud_vswitch.this : v.id]
}

output "vswitch_by_name" {
  description = "Map of VSwitch name -> VSwitch ID"
  value       = { for k, v in alicloud_vswitch.this : v.vswitch_name => v.id }
}
