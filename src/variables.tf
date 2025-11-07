variable "location" {
  description = "Azure region where resources will be created"
  type        = string
  default     = "eastus"
}

variable "resource_groups" {
  description = "Map of resource groups and associated data platform components"
  type = map(object({
    data_factory = list(object({
      name = string
    }))
    databricks = list(object({
      name = string
    }))
    key_vaults = optional(list(object({
      name = string
    })), [])
  }))
}
