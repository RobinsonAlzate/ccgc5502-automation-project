output "avs_name" { value = azurerm_availability_set.this.name }
output "vm_names" { value = [for vm in azurerm_linux_virtual_machine.this : vm.name] }
output "fqdns" { value = { for k, p in azurerm_public_ip.this : k => p.fqdn } }
output "public_ips" { value = { for k, p in azurerm_public_ip.this : k => p.ip_address } }
output "private_ips" { value = { for k, n in azurerm_network_interface.this : k => n.private_ip_address } }
output "nic_ids" { value = { for k, n in azurerm_network_interface.this : k => n.id } }
