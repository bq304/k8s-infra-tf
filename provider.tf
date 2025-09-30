# 告诉 Terraform 我们要连接到哪个平台（vSphere）
terraform {
  required_providers {
    vsphere = {
      source  = "hashicorp/vsphere"
      version = "~> 2.0"
    }
  }
}

# 连接到你的 vCenter Server
# 密码建议使用环境变量传入，不要硬编码

provider "vsphere" {
  user           = var.vsphere_user
  password       = var.vsphere_password
  vsphere_server = var.vsphere_server

  # 允许使用自签名证书
  allow_unverified_ssl = true
}