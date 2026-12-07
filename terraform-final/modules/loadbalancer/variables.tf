variable "rg_name" { type = string }
variable "location" { type = string }
variable "tags" { type = map(string) }
variable "name" { type = string }
variable "dns_label" { type = string }
variable "nic_ids" { type = map(string) }
