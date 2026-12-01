resource "alicloud_instance" "this" {
  for_each = var.ecs_instances

  instance_name        = each.value.instance_name
  instance_type        = each.value.instance_type
  image_id             = each.value.image_id
  availability_zone    = each.value.zone_id
  vswitch_id           = var.vswitch_ids[each.value.vswitch_key]
  private_ip           = each.value.private_ip
  security_groups      = var.security_group_ids
  system_disk_category = each.value.system_disk_category
  system_disk_size     = each.value.system_disk_size

  tags = merge(
    {
      Name      = each.value.instance_name
      Env       = var.environment
      ManagedBy = "terraform"
    },
    var.common_tags
  )
}
