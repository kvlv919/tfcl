output "vpc_id" {
  # 只读引用，不做托管
  value = var.vpc_id
}

output "vswitch_ids" {
  value = module.network.vswitch_ids
}

output "security_group_id" {
  value = module.compute.security_group_id
}

output "instance_ids" {
  value = module.compute.instance_ids
}

output "private_ips" {
  value = module.compute.private_ips
}
