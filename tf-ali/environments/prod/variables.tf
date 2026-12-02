variable "region" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "environment" {
  type = string
}

# dev/prod 共用同一个已存在的 VPC，只读引用
variable "vpc_id" {
  description = "Shared existing VPC ID (read-only)"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block, used for SG SSH source"
  type        = string
}

variable "vpc_name" {
  description = "VPC name, used by data source filter"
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
  type      = string
  sensitive = true
}

variable "common_tags" {
  type    = map(string)
  default = {}
}
