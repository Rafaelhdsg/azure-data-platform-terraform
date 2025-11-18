variable "name" {
  description = "Databricks workspace name."
  type        = string
}

variable "resource_group_name" {
  description = "Parent Resource Group."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "sku" {
  description = "Databricks SKU."
  type        = string

  validation {
    condition     = contains(["standard", "premium", "trial"], var.sku)
    error_message = "SKU must be one of: standard, premium, trial."
  }
}

variable "tags" {
  description = "Resource tags."
  type        = map(string)
}

variable "public_network_access" {
  description = "Whether public network access is enabled."
  type        = bool
  default     = true
}

variable "managed_resource_group_name" {
  description = "Optional Managed Resource Group ID."
  type        = string
  default     = null
}
