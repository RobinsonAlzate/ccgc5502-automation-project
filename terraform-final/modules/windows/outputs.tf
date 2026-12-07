output "avs_name" { value = azurerm_availability_set.this.name }
output "vm_name" { value = azurerm_windows_virtual_machine.this.name }
output "vm_id" { value = azurerm_windows_virtual_machine.this.id }
output "fqdn" { value = azurerm_public_ip.this.fqdn }
output "public_ip" { value = azurerm_public_ip.this.ip_address }
output "private_ip" { value = azurerm_network_interface.this.private_ip_address }
