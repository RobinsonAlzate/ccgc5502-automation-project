output "vnet_name" { value = azurerm_virtual_network.this.name }
output "vnet_address_space" { value = azurerm_virtual_network.this.address_space }

output "subnet_ids" {
  value = { web = azurerm_subnet.web.id, app = azurerm_subnet.app.id }
}
output "subnet_names" {
  value = { web = azurerm_subnet.web.name, app = azurerm_subnet.app.name }
}
output "subnet_cidrs" {
  value = { web = azurerm_subnet.web.address_prefixes, app = azurerm_subnet.app.address_prefixes }
}
output "nsg_names" {
  value = { web = azurerm_network_security_group.web.name, app = azurerm_network_security_group.app.name }
}
