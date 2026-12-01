resource "alicloud_security_group" "prod" {
  security_group_name = "prod-sg"
  vpc_id              = var.vpc_id
  description         = "Security group for prod environment"
}

resource "alicloud_security_group_rule" "allow_ssh" {
  security_group_id = alicloud_security_group.prod.id
  type              = "ingress"
  ip_protocol       = "tcp"
  port_range        = "22/22"
  cidr_ip           = "0.0.0.0/0"
  policy            = "accept"
  priority          = 1
}

resource "alicloud_security_group_rule" "allow_all_egress" {
  security_group_id = alicloud_security_group.prod.id
  type              = "egress"
  ip_protocol       = "all"
  port_range        = "-1/-1"
  cidr_ip           = "0.0.0.0/0"
  policy            = "accept"
  priority          = 1
}
