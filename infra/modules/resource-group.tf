variable "location" {
  default = "westeurope"
  description = "Location for all the resources"
  type = string
}

variable "rg_name" {
    default = null
    description = "Resourge group name for the deployment solution"
    type = string
}

resource "azurerm_resource_group" "rg" {
  name = var.rg_name
  location = var.location
}