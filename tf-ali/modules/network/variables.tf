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

# 新增：已有 VSwitch 的 ID 列表，用于 data source 读取
variable "existing_vswitch_ids" {
  description = "List of existing VSwitch IDs to reference (dev/prod share same VSwitches)"
  type        = list(string)
  default     = []
}
