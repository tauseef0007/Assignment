terraform {
  required_version = ">= 1.0.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}
#  backend "azurerm" {
#   depends_on = [ module.STG]
#   storage_account_name = "tauseefstg001"
#     resource_group_name  = "prod-rg"
#     container_name       = "tfstate"
#     key                  = "prod.tfstate"
#   }
# }

provider "azurerm" {
  # Configuration options
  features {}
  subscription_id = "86c2c7ab-0841-425a-9004-95c83c2075de"
}
