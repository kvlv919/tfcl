terraform {
  backend "local" {
    #bucket = "tf-ali-oss-01-ma"
    #prefix = "env:/prod/tf-ali-my"
    path    = "terraform.tfstate"
    #region = "ap-southeast-8"

    # 单人测试，不启用 OTS 锁

    # AK/SK 通过环境变量注入：
    #   ALICLOUD_ACCESS_KEY
    #   ALICLOUD_SECRET_KEY
  }
}
