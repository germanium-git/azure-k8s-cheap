terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.28.0"
    }
  }
  cloud {
    organization = "mygermanium"

    workspaces {
      name = "azure-k8s-cheap"
    }
  }
}


provider "azurerm" {
  features {}
}

provider "local" {
}