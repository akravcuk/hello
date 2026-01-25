variable "location" {
  default = "westeurope"
  description = "Location for all the resources"
  type = string
}

variable "vnet_name" {
  default = null
  description = "Virtual network name"
  type = string
}

variable "snet_name" {
  default = null
  description = "Subnet name with VM"
  type = string
}

resource "azurerm_virtual_network" "vnet" {
  name = var.vnet_name
  location = var.location
  resource_group_name = var.rg_name
  address_space = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "name" {
  name = var.snet_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  resource_group_name = var.rg_name
  address_prefixes = ["10.0.0.0/24"]
}
