output "instance_ips" {
  description = "IP addresses of the provisioned VMs"
  value       = { for vm in vsphere_virtual_machine.k8s_node : vm.name => vm.default_ip_address }
}