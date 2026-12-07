terraform {
  backend "azurerm" {
    resource_group_name  = "tfstaten10028935RG"
    storage_account_name = "tfstaten10028935sa"
    container_name       = "tfstatefiles"
    key                  = "ccgc5502-final.tfstate"
  }
}
