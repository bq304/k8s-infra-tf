# 核心文件，定义要创建的9台虚拟机资源
resource "vsphere_virtual_machine" "k8s_node" {
  count = 9

  name             = "k8s-node-${count.index + 1}"
  resource_pool_id = data.vsphere_resource_pool.pool.id
  datastore_id     = data.vsphere_datastore.datastore.id
  folder           = "CBQ/k8s"
  firmware = "efi"
  num_cpus = 2
  memory   = 4096

  guest_id  = data.vsphere_virtual_machine.template.guest_id
  scsi_type = data.vsphere_virtual_machine.template.scsi_type

  network_interface {
    network_id   = data.vsphere_network.network.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }

  # 系统盘 (来自模板)
  disk {
    label            = "disk0"
    size             = data.vsphere_virtual_machine.template.disks[0].size
    thin_provisioned = data.vsphere_virtual_machine.template.disks[0].thin_provisioned
  }

  # 额外添加一块40G的数据盘
  disk {
    label            = "disk1"
    size             = 40
    unit_number      = 1
    thin_provisioned = true
  }

  # 从模板克隆
  clone {
    template_uuid = data.vsphere_virtual_machine.template.id

    customize {
      linux_options {
        host_name = "k8s-node-${count.index + 1}"
        domain    = "local"
      }
      network_interface {} # 使用 DHCP
    }
  }
}