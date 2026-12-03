region            = "ap-southeast-8"
availability_zone = "ap-southeast-8b"
environment       = "prod"

# 与 dev 共用同一个 VPC（只读引用，不托管）
vpc_id   = "vpc-v1sq627xd95liwc8tfyya"
vpc_name = "vpc-01-ma"
vpc_cidr = "10.10.10.0/24"

vswitches = {
  "vsw01" = {
    vswitch_name = "vsw01"
    cidr_block   = "10.10.10.0/25"
  }
}

existing_vswitch_ids = ["vsw-v1s1dna3td5fb3knq5dyz"]

ecs_instances = {
  "prod-ecs-01" = {
    instance_name        = "prod-ecs-01"
    vswitch_key          = "vsw01"
    private_ip           = "10.10.10.12"
    instance_type        = "ecs.u2a-c1m2.large"
    image_id             = "ubuntu_24_04_x64_20G_alibase_20261016.vhd"
    zone_id              = "ap-southeast-8b"
    system_disk_category = "cloud_essd"
    system_disk_size     = 20
  }
}

common_tags = {
  Project   = "tfcl"
  ManagedBy = "terraform"
}
