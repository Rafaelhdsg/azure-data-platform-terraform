variable "databricks_workspace_name" {
  description = "The name for the Azure Databricks Workspace."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The Azure region."
  type        = string
}

variable "sku" {
  description = "The SKU for the Databricks Workspace (e.g., standard, premium, trial)."
  type        = string
}

variable "tags" {
  description = "A map of tags."
  type        = map(string)
}