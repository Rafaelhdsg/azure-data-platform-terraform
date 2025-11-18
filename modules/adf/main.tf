# -------------------------------------------------------------
# Azure Data Factory Module (Enterprise Standard)
# -------------------------------------------------------------

resource "azurerm_data_factory" "adf" {
  name                = var.adf_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  # GitHub Integration ----------------------------------------
  dynamic "github_configuration" {
    for_each = local.using_github ? { github = var.git_configuration } : {}
    content {
      account_name    = github_configuration.value.account_name
      repository_name = github_configuration.value.repository_name
      branch_name     = github_configuration.value.branch_name
      root_folder     = github_configuration.value.root_folder
    }
  }

  # Azure DevOps Integration ----------------------------------
  dynamic "vsts_configuration" {
    for_each = local.using_azuredevops ? { azdo = var.git_configuration } : {}
    content {
      account_name    = vsts_configuration.value.account_name
      project_name    = vsts_configuration.value.project_name
      repository_name = vsts_configuration.value.repository_name
      branch_name     = vsts_configuration.value.branch_name
      root_folder     = vsts_configuration.value.root_folder
      tenant_id       = vsts_configuration.value.tenant_id
    }
  }
}
