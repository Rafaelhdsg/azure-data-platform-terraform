resource "azurerm_databricks_workspace" "dbw" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.sku
  tags                = var.tags

  public_network_access_enabled = var.public_network_access

  # Managed RG (only valid if sku == "premium")
  managed_resource_group_id = local.enable_managed_rg ? var.managed_resource_group_name : null
}
