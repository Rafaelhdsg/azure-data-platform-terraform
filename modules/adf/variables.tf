variable "adf_name" {
  description = "Name of the Azure Data Factory instance."
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group name."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "tags" {
  description = "Resource tags."
  type        = map(string)
}

variable "key_vault_id" {
  description = "Key Vault ID (future Linked Services)."
  type        = string
  default     = null
}

variable "git_configuration" {
  description = "Git integration configuration. Null = Live Mode."
  type = object({
    git_type        = string
    account_name    = string
    repository_name = string
    branch_name     = string
    root_folder     = string
    project_name    = optional(string)
    tenant_id       = optional(string)
  })
  default = null
}
