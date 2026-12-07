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
