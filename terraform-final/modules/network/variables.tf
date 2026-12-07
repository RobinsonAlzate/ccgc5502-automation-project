variable "rg_name" { type = string }
variable "location" { type = string }
variable "tags" { type = map(string) }
variable "vnet_name" { type = string }
variable "vnet_cidr" { type = list(string) }
variable "subnet_names" { type = map(string) }
variable "subnet_cidrs" { type = map(string) }
variable "nsg_names" { type = map(string) }
variable "nsg_web_rules" { type = map(object({ priority = number, port = string })) }
variable "nsg_app_rules" { type = map(object({ priority = number, port = string })) }
