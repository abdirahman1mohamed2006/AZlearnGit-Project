terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.50.0, < 5.0.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-learn-git-state"
    storage_account_name = "abdirahmantfstate01"
    container_name       = "tfstate"
    key                  = "workload.tfstate"
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}

  subscription_id = var.subscription_id
}
