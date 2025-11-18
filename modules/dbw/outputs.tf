output "id" {
  description = "Databricks Workspace ID."
  value       = azurerm_databricks_workspace.dbw.id
}

output "url" {
  description = "Databricks workspace URL."
  value       = azurerm_databricks_workspace.dbw.workspace_url
}

output "managed_rg_id" {
  description = "Managed Resource Group ID (if provided)."
  value       = azurerm_databricks_workspace.dbw.managed_resource_group_id
}
