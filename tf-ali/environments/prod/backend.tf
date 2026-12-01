terraform {
  required_version = ">= 1.0"

  required_providers {
    alicloud = {
      source  = "aliyun/alicloud"
      version = "~> 2.2"
    }
  }

  backend "oss" {
    bucket = "tf-ali-oss-01"
    prefix = "env:/prod/tf-ali"
    key    = "terraform.tfstate"
    region = "cn-hangzhou"
  }
}
