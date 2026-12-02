variable "environment" {
  description = "Environment name, e.g. dev/prod"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where ECS instances will be created"
  type        = string
}

variable "vswitch_ids" {
  description = "Map of vswitch_key to vswitch_id"
  type        = map(string)
}

variable "security_group_ids" {
  description = "List of security group IDs to attach"
  type        = list(string)
  default     = []
}

variable "ecs_instances" {
  description = "Map of ECS instance configurations"
  type = map(object({
    instance_name        = string
    vswitch_key          = string
    private_ip           = string
    instance_type        = string
    image_id             = string
    zone_id              = string
    system_disk_category = string
    system_disk_size     = number
  }))
}

variable "common_tags" {
  description = "Tags to apply to all ECS instances"
  type        = map(string)
  default     = {}
}
