output "vpc_id" {
  description = "VPC ID"
  value       = module.network.vpc_id
}

output "vswitch_ids" {
  description = "Map of VSwitch names to IDs"
  value       = module.network.vswitch_ids
}
