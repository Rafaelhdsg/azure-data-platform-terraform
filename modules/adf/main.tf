resource "azurerm_data_factory" "adf" {
  name                = var.adf_name
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}