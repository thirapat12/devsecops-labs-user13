terraform {
  required_version = ">= 1.1.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0" # ที่มากกว่า 5.0 ใน major นี้เท่่านั้น
    }
  }

  backend "azurerm" {
    storage_account_name = "stdevsecopstfstate"
    container_name       = "tfstate-user13"
    key                  = "lab4.tfstate" # Keep on cloud
    use_azuread_auth     = true           # use azure auth access ( authentication )
  }
}
