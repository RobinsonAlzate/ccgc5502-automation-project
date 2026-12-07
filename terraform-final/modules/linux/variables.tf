variable "rg_name" { type = string }
variable "location" { type = string }
variable "tags" { type = map(string) }
variable "subnet_id" { type = string }
variable "avs_name" { type = string }
variable "vms" { type = map(object({ dns_label = string })) }
variable "admin_username" { type = string }
variable "ssh_public_key_path" { type = string }
variable "os_disk" { type = object({ type = string, size_gb = number, caching = string }) }
variable "image" { type = object({ publisher = string, offer = string, sku = string, version = string }) }

variable "vm_size" {
  type        = string
  description = "1 vCPU size so 3 Linux + 1 Windows stay inside a 4 vCPU quota"
}

variable "data_disk_gb" {
  type    = number
  default = 10
}

variable "ansible_dir" { type = string }
variable "playbook_file" { type = string }
