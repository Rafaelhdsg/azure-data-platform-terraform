# LDZ001 Development Environment - Terraform orchestration for Data Platform components (ADF + Databricks)

# Creates the Resource Group for this environment
resource "azurerm_resource_group" "rg" {
  name     = "rg-ldz001-dev"
  location = var.location
  tags     = var.tags
}

# Deploys the Azure Data Factory module
module "data_factory" {
  source = "../../modules/adf"

  adf_name            = "adf-ldz001-dev"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  tags                = var.tags
}

# Deploys the Azure Databricks module
module "databricks" {
  source = "../../modules/databricks"

  databricks_workspace_name = "dbw-ldz001-dev"
  resource_group_name       = azurerm_resource_group.rg.name
  location                  = azurerm_resource_group.rg.location
  sku                       = "standard"
  tags                      = var.tags
}