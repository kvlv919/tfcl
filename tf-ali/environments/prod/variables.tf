variable "environment" {
  description = "Environment name, e.g. prod"
  type        = string
  default     = "prod"
}

variable "vpc_id" {
  description = "ID of the shared VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name of the shared VPC"
  type        = string
}

variable "available_zone" {
  description = "Availability zone for VSwitches"
  type        = string
}

variable "vswitches" {
  description = "Map of VSwitch configurations"
  type = map(object({
    cidr_block = string
    zone_id    = string
  }))
}

variable "ecs_instances" {
  description = "Map of ECS instance configurations"
  type = map(object({
    instance_name         = string
    vswitch_key           = string
    private_ip            = string
    instance_type         = string
    image_id              = string
    zone_id               = string
    system_disk_category  = string
    system_disk_size      = number
  }))
}

variable "common_tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
