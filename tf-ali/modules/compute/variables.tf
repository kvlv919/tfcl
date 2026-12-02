variable "environment" {
  description = "Environment name (dev / prod)"
  type        = string
}

variable "region" {
  description = "Region"
  type        = string
}

variable "availability_zone" {
  description = "Single AZ for ECS (same as VSwitch AZ)"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID that the security group belongs to"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block, used as SG ingress source (SSH from internal only)"
  type        = string
}

variable "vswitch_ids" {
  description = "Map of logical VSwitch name -> VSwitch ID (from module.network)"
  type        = map(string)
}

variable "ecs_login_password" {
  description = "ECS login password, injected from GitHub Secret ECS_LOGIN"
  type        = string
  sensitive   = true
}

variable "ecs_instances" {
  description = <<-EOT
    Map of ECS instance configs keyed by logical name.
    vswitch_key must match a key in var.vswitch_ids.
  EOT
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
  description = "Tags merged into every resource"
  type        = map(string)
  default     = {}
}
