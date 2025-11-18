locals {
  # Git toggle
  enable_git        = var.git_configuration != null
  using_github      = local.enable_git && var.git_configuration.git_type == "GitHub"
  using_azuredevops = local.enable_git && var.git_configuration.git_type == "AzureDevOps"

  # Reserved for future Key Vault integration
  key_vault_id = var.key_vault_id
}
