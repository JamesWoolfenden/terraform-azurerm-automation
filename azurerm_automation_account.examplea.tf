resource "azurerm_automation_account" "examplea" {
  name                          = var.automation_account.name
  resource_group_name           = var.automation_account.resource_group_name
  location                      = var.automation_account.location
  sku_name                      = var.automation_account.sku_name
  public_network_access_enabled = var.public_network_access_enabled
  local_authentication_enabled  = var.local_authentication_enabled

  dynamic "identity" {
    for_each = local.identity
    content {
      type         = identity.value.type
      identity_ids = identity.value.identity_ids
    }
  }

  dynamic "encryption" {
    for_each = local.encryption
    content {
      key_vault_key_id          = encryption.value.key_vault_key_id
      user_assigned_identity_id = encryption.value.user_assigned_identity_id
    }
  }

  tags = var.tags
}
