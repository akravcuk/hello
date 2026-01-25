# version 0.2
# 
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

module "rg_module" {
  source = "./modules/resource-group.tf"

  location = "westeurope"
  rg_name = "sandbox-001-rg"
}


