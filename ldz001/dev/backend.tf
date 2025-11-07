# This backend stores the Terraform state file for the LDZ001 development environment,

terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state-prod"
    storage_account_name = "sttfstateplatform"
    container_name       = "tfstate"
    key                  = "ldz001/dev/data-platform.terraform.tfstate"
  }
}