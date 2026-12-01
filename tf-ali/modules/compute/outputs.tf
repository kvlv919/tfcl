output "instance_ids" {
  description = "Map of ECS instance names to their IDs"
  value = {
    for k, v in alicloud_instance.this :
    k => v.id
  }
}

output "private_ips" {
  description = "Map of ECS instance names to their private IPs"
  value = {
    for k, v in alicloud_instance.this :
    k => v.private_ip
  }
}

output "all_instances" {
  description = "Full attributes of all ECS instances"
  value       = alicloud_instance.this
}
