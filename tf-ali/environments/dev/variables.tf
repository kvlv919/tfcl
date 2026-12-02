variable "region" {
  description = "Region, e.g. ap-southeast-8"
  type        = string
}

variable "availability_zone" {
  description = "Single AZ for all resources in this environment"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "Existing VPC ID (shared by dev & prod, read-only via data source)"
  type        = string
}

variable "vpc_name" {
  description = "Existing VPC name, used by data source filter"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block, for documentation / SG rule source"
  type        = string
}

variable "vswitches" {
  type = map(object({
    vswitch_name = string
    cidr_block   = string
  }))
}

variable "ecs_instances" {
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

variable "ecs_login_password" {
  description = "ECS login password (from GitHub Secret ECS_LOGIN)"
  type        = string
  sensitive   = true
}

variable "common_tags" {
  type    = map(string)
  default = {}
}
