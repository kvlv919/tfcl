variable "environment" {
  type    = string
  default = "dev"
}

variable "vpc_id" {
  type = string
}

variable "vpc_name" {
  type = string
}

variable "available_zone" {
  type = string
}

variable "vswitches" {
  type = map(object({
    cidr_block = string
    zone_id    = string
  }))
}

variable "ecs_instances" {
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
  type    = map(string)
  default = {}
}
