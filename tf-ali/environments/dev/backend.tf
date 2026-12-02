terraform {
  backend "local" {
    #bucket = "tf-ali-oss-01-ma"
    #prefix = "env:/dev/tf-ali-my"
    path    = "terraform.tfstate"
    #region = "ap-southeast-8"

    # 单人测试，不启用 OTS 锁
    # tablestore_endpoint / tablestore_instance / tablestore_table 均不配置

    # AK/SK 通过环境变量注入，不写在此处：
    #   ALICLOUD_ACCESS_KEY
    #   ALICLOUD_SECRET_KEY
  }
}
