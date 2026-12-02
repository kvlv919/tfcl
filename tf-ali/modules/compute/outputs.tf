output "security_group_id" {
  description = "Security group ID for this environment"
  value       = alicloud_security_group.this.id
}

output "instance_ids" {
  description = "Map of logical name -> ECS instance ID"
  value       = { for k, v in alicloud_instance.this : k => v.id }
}

output "private_ips" {
  description = "Map of logical name -> private IP"
  value       = { for k, v in alicloud_instance.this : k => v.private_ip }
}

output "instance_summary" {
  description = "Human-readable summary"
  value = {
    for k, v in alicloud_instance.this : k => {
      id         = v.id
      private_ip = v.private_ip
      az         = v.availability_zone
    }
  }
}
