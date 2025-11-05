locals {
  rg_configs = {
    for rg_name, rg_data in var.resource_groups :
    rg_name => {
      data_factory = rg_data.data_factory
      databricks   = rg_data.databricks
      key_vaults   = try(rg_data.key_vaults, [])
    }
  }
}
