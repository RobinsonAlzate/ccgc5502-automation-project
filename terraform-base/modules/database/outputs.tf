output "fqdn" { value = azurerm_postgresql_flexible_server.this.fqdn }
output "db_name" { value = azurerm_postgresql_flexible_server_database.this.name }
output "admin" { value = var.admin }

output "password" {
  value     = random_password.db.result
  sensitive = true
}
