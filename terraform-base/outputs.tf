output "resource_group" { value = module.rg.name }
output "vnet_name" { value = module.network.vnet_name }
output "vnet_address_space" { value = module.network.vnet_address_space }
output "subnet_names" { value = module.network.subnet_names }
output "subnet_address_spaces" { value = module.network.subnet_cidrs }
output "nsg_names" { value = module.network.nsg_names }

output "linux_avs" { value = module.linux.avs_name }
output "linux_hostnames" { value = module.linux.vm_names }
output "linux_fqdns" { value = module.linux.fqdns }
output "linux_private_ips" { value = module.linux.private_ips }
output "linux_public_ips" { value = module.linux.public_ips }

output "windows_hostname" { value = module.windows.vm_name }
output "windows_fqdn" { value = module.windows.fqdn }
output "windows_private_ip" { value = module.windows.private_ip }
output "windows_public_ip" { value = module.windows.public_ip }

output "lb_name" { value = module.loadbalancer.lb_name }
output "lb_fqdn" { value = module.loadbalancer.fqdn }
output "lb_public_ip" { value = module.loadbalancer.public_ip }
output "storage_account" { value = module.storage.account_name }
output "log_analytics_workspace" { value = module.monitoring.workspace_name }
output "recovery_vault" { value = module.backup.vault_name }
output "postgres_fqdn" { value = module.database.fqdn }
output "postgres_database" { value = module.database.db_name }

output "postgres_admin_password" {
  value     = module.database.password
  sensitive = true
}
