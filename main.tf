terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "lab" {
  name     = "rg-tf-lab"
  location = "eastus"
  tags     = { env = "lab" }
}

resource "sttflabcurtis1217" "lab" {
  name                     = "sttflabcurtis1217"   # must be globally unique, lowercase, 3-24 chars
  resource_group_name      = azurerm_resource_group.lab.name
  location                 = azurerm_resource_group.lab.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
}
