terraform {
  required_providers {
    alicloud = {
      source  = "aliyun/alicloud"
      version = "~> 2.4"
    }
  }
}

# ----------------------------------------------------------------------------
# 安全组：本环境 ECS 共用同一个 SG
#   - 只放通内网 SSH（源为 VPC CIDR 10.10.0.0/16），不开公网 22
#   - 出方向全放通，便于 ECS 装包 / 调 API
# ----------------------------------------------------------------------------
resource "alicloud_security_group" "this" {
  security_group_name        = "${var.environment}-sg"
  description = "Security group for ${var.environment} environment (Johor)"
  vpc_id      = var.vpc_id

  tags = merge(var.common_tags, {
    Env  = var.environment
    Name = "${var.environment}-sg"
  })
}

resource "alicloud_security_group_rule" "ingress_ssh_from_vpc" {
  security_group_id = alicloud_security_group.this.id
  type              = "ingress"
  ip_protocol       = "tcp"
  port_range        = "22/22"
  cidr_ip           = var.vpc_cidr     # 仅 VPC 内网(10.10.10.0/24)，不对公网开放
  policy            = "accept"
  priority          = 1
  description       = "SSH from VPC internal only"
}

resource "alicloud_security_group_rule" "egress_allow_all" {
  security_group_id = alicloud_security_group.this.id
  type              = "egress"
  ip_protocol       = "all"
  port_range        = "-1/-1"
  cidr_ip           = "0.0.0.0/0"
  policy            = "accept"
  priority          = 1
  description       = "Allow all outbound"
}

# ----------------------------------------------------------------------------
# ECS 实例
#   - 不分配公网 IP（internet_max_bandwidth_out = 0）
#   - 全部落在 var.availability_zone 指定的同一可用区
# ----------------------------------------------------------------------------
resource "alicloud_instance" "this" {
  for_each = var.ecs_instances

  instance_name        = each.value.instance_name
  host_name            = each.value.instance_name
  instance_type        = each.value.instance_type
  image_id             = each.value.image_id
  availability_zone    = each.value.zone_id
  security_groups      = [alicloud_security_group.this.id]
  vswitch_id           = var.vswitch_ids[each.value.vswitch_key]
  private_ip           = each.value.private_ip

  # 不分配公网 IP
  internet_max_bandwidth_out = 0
  allocate_public_ip         = false

  # 登录凭据（来自 GitHub Secret ECS_LOGIN）
  password = var.ecs_login_password

  # 系统盘
  system_disk_category = each.value.system_disk_category
  system_disk_size     = each.value.system_disk_size

  # 计费
  instance_charge_type = "PostPaid"

  # 防止误删（测试阶段关掉，方便销毁重建）
  deletion_protection = false

  tags = merge(var.common_tags, {
    Env  = var.environment
    Name = each.value.instance_name
  })

  lifecycle {
    # 密码变更不触发重建（in-place 可改）
    ignore_changes = [host_name]
  }
}
