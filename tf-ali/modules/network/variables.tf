variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
}

variable "vpc_name" {
  description = "Existing VPC name"
  type        = string
}

variable "available_zone" {
  description = "AZ for all VSwitches"
  type        = string
}

variable "vswitches" {
  description = "Map of VSwitch configurations keyed by logical name"
  type = map(object({
    cidr_block = string
    zone_id    = string
  }))
}

variable "environment" {
  description = "Environment name"
  type        = string
}
