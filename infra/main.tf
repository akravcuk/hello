terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version= "~> 4.1"
    }
  }
  backend "azurerm" {
    resource_group_name = "tf-state-rg"
    storage_account_name = "tfstate911st"
    container_name = "state"
    key = "hello.tfstate"

    use_azuread_auth = true
  }
}

provider "azurerm" {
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