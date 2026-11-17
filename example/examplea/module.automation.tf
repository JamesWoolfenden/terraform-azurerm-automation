# holden:ignore:HLD_TF_026 the example intentionally calls the module under test via ../../ so it always exercises the working tree
module "automation" {
  source = "../../"

  automation_account = {
    name                = var.name
    resource_group_name = azurerm_resource_group.examplea.name
    location            = azurerm_resource_group.examplea.location
  }

  public_network_access_enabled = false
  local_authentication_enabled  = false

  identity = {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.examplea.id]
  }

  encryption = {
    key_vault_key_id          = azurerm_key_vault_key.examplea.id
    user_assigned_identity_id = azurerm_user_assigned_identity.examplea.id
  }

  variables_bool     = var.variables_bool
  variables_datetime = var.variables_datetime
  variables_int      = var.variables_int
  variables_string   = var.variables_string
  runbooks           = var.runbooks

  diagnostic_setting = {
    log_analytics_workspace_id = azurerm_log_analytics_workspace.examplea.id
  }

  tags = var.tags

  depends_on = [azurerm_role_assignment.examplea]
}
