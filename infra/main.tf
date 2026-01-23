terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version= "~> 4.1"
    }
  }
}

provider "azurerm" {
  subscription_id = ""
  features {}
}

variable "location" {
    default = "westeurope"
    description = "Location for all the resources"
    type = string
}

resource "azurerm_resource_group" "rg" {
  name = "sandbox-001-rg"
  location = var.location
}