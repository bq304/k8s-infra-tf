terraform {
  required_providers {
    vsphere = {
      # 这里更新为新的官方地址
      source  = "vmware/vsphere"
      version = "~> 2.0"
    }
  }
}

# 连接到你的 vCenter Server
provider "vsphere" {
  # 我们改回使用变量，这是更规范和安全的方式
  user           = var.vsphere_user
  password       = var.vsphere_password
  vsphere_server = var.vsphere_server

  # 允许使用自签名证书
  allow_unverified_ssl = true

  # 新增下面这行，将 API 超时时间从默认的 5 分钟延长到 30 分钟
  api_timeout          = 30
}