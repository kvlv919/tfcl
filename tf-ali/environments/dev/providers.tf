terraform {
  required_version = "~> 1.17.2"

  required_providers {
    alicloud = {
      source  = "aliyun/alicloud"
      version = "~> 2.4"
    }
  }
}

provider "alicloud" {
  region = var.region
  # AK/SK 从环境变量 ALICLOUD_ACCESS_KEY / ALICLOUD_SECRET_KEY 读取
}
