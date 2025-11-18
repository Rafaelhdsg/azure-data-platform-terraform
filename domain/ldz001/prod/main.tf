# LDZ001 Production Environment - Terraform orchestration for Data Platform components (ADF + Databricks)

# Creates the Resource Group for this environment
resource "azurerm_resource_group" "rg" {
  name     = "rg-${local.prefix}"
  location = var.location
  tags     = var.tags
}

# Deploys the Azure Data Factory module
module "data_factory" {
  source = "../../modules/adf"

  adf_name            = "adf-${local.prefix}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  tags                = var.tags
}

# Deploys the Azure Databricks module
module "databricks" {
  source = "../../modules/databricks"

  databricks_workspace_name = "dbw-${local.prefix}"
  resource_group_name       = azurerm_resource_group.rg.name
  location                  = azurerm_resource_group.rg.location

  # Production-grade SKU for higher resilience and performance
  sku = "premium"

  tags = var.tags
}
