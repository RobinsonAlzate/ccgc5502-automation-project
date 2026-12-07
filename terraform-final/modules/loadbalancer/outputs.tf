output "lb_id" { value = azurerm_lb.this.id }
output "lb_name" { value = azurerm_lb.this.name }
output "fqdn" { value = azurerm_public_ip.lb.fqdn }
output "public_ip" { value = azurerm_public_ip.lb.ip_address }
