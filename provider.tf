terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-tf-backend-logipulse"
    storage_account_name = "sttfbackendlogipulse"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
    subscription_id      = "519106f4-cfa7-4c39-a811-2c6688b430cf"
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.development_subscription_id
}