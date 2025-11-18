output "resource_group_name" {
  description = "The name of the Resource Group for LDZ001 prod."
  value       = azurerm_resource_group.rg.name
}

output "data_factory_id" {
  description = "Resource ID of the Azure Data Factory."
  value       = module.data_factory.data_factory_id
}

output "data_factory_name" {
  description = "Name of the Azure Data Factory."
  value       = module.data_factory.adf_name
}

output "databricks_workspace_id" {
  description = "Resource ID of the Databricks workspace."
  value       = module.databricks.databricks_workspace_id
}

output "databricks_workspace_url" {
  description = "URL of the Databricks workspace."
  value       = module.databricks.databricks_workspace_url
}
