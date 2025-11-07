output "data_factory_name" {
  description = "The name of the created Azure Data Factory for the dev environment."
  value       = module.data_factory.adf_name
}

output "databricks_workspace_url" {
  description = "The URL of the created Azure Databricks workspace for the dev environment."
  value       = module.databricks.databricks_workspace_url
}