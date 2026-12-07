variable "rg_name" { type = string }
variable "location" { type = string }
variable "tags" { type = map(string) }
variable "subnet_id" { type = string }
variable "avs_name" { type = string }
variable "vm_name" { type = string }
variable "dns_label" { type = string }
variable "vm_size" { type = string }
variable "admin_username" { type = string }
variable "os_disk" { type = object({ type = string, size_gb = number, caching = string }) }
variable "image" { type = object({ publisher = string, offer = string, sku = string, version = string }) }

variable "admin_password" {
  type      = string
  sensitive = true
}
