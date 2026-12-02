variable "environment" {
  description = "Environment name (dev / prod)"
  type        = string
}

variable "vpc_id" {
  description = "Existing VPC ID (created & managed in dev; referenced by data source)"
  type        = string
}

variable "vpc_name" {
  description = "Existing VPC name, used to filter the data source"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block (SG ingress source)"
  type        = string
}

variable "region" {
  description = "Region, e.g. ap-southeast-8"
  type        = string
}

variable "availability_zone" {
  description = "Single AZ for all VSwitches in this environment (no cross-AZ)"
  type        = string
}

variable "vswitches" {
  description = "Map of VSwitch configurations keyed by logical name"
  type = map(object({
    vswitch_name = string
    cidr_block   = string
  }))
}
