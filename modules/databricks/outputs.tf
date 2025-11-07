output "databricks_workspace_id" {
  description = "The ID of the Azure Databricks Workspace."
  value       = azurerm_databricks_workspace.dbw.id
}

output "databricks_workspace_url" {
  description = "The URL of the Azure Databricks Workspace."
  value       = azurerm_databricks_workspace.dbw.workspace_url
}