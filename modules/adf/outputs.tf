output "adf_id" {
  description = "The ID of the Azure Data Factory."
  value       = azurerm_data_factory.adf.id
}

output "adf_name" {
  description = "The name of the Azure Data Factory."
  value       = azurerm_data_factory.adf.name
}