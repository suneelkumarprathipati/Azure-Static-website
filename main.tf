terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

# Change location if you prefer
variable "location" { 
  description = "Azure region for resources"
  type        = string
  default     = "East US" 
}

# Storage account names must be globally unique, 3–24 lowercase letters/numbers only
variable "storage_account_name" {
  description = "Globally unique storage account name (lowercase letters and numbers only)"
  type        = string
  default     = "clouddevstatic123" # ← CHANGE THIS to something unique before apply
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-static-website"
  location = var.location
}

resource "azurerm_storage_account" "storage" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  static_website {
    index_document = "index.html"
  }
}

resource "azurerm_storage_blob" "index" {
  name                   = "index.html"
  storage_account_name   = azurerm_storage_account.storage.name
  storage_container_name = "$web"
  type                   = "Block"
  source                 = "index.html"
}

output "static_website_url" {
  value       = azurerm_storage_account.storage.primary_web_endpoint
  description = "Your site is live here"
}
