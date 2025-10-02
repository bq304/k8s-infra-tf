# 存放所有需要自定义的变量，比如用户名、密码、模板名称等

variable "vsphere_user" {
  type        = string
  description = "vCenter 用户名"
}

variable "vsphere_password" {
  type        = string
  description = "vCenter 密码"
  sensitive   = true
}

variable "vsphere_server" {
  type        = string
  description = "vCenter 服务器的域名"
  default     = "vsphere.wsy"
}

variable "vsphere_datacenter" {
  description = "vCenter 数据中心的名称"
  # 请根据你的实际情况修改
  default     = "LanxiJun" 
}

variable "vsphere_resource_pool" {
  description = "vCenter 资源池名称"
  # 请根据你的实际情况修改
  default     = "Test"
}

variable "vsphere_datastore" {
  description = "vCenter 数据存储的名称"
  # 请根据你的实际情况修改
  default     = "HDD01"
}

variable "vsphere_network" {
  description = "vCenter 网络的名称"
  # 请根据你的实际情况修改
  default     = "VM Network"
}

variable "vm_template" {
  description = "虚拟机模板的名称"
  # 【重要】请修改为你刚刚创建的模板名称
  default     = "roky-template"
}