resource "azurerm_key_vault" "examplea" {
  name                          = var.name
  location                      = azurerm_resource_group.examplea.location
  resource_group_name           = azurerm_resource_group.examplea.name
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  sku_name                      = "premium"
  purge_protection_enabled      = true
  soft_delete_retention_days    = 90
  rbac_authorization_enabled    = true
  public_network_access_enabled = false

  network_acls {
    bypass         = "AzureServices"
    default_action = "Deny"
  }
}

resource "azurerm_key_vault_key" "examplea" {
  name            = var.name
  key_vault_id    = azurerm_key_vault.examplea.id
  key_type        = "RSA-HSM"
  key_size        = 3072
  key_opts        = ["unwrapKey", "wrapKey"]
  expiration_date = var.expiration_date

  rotation_policy {
    automatic {
      time_before_expiry = "P30D"
    }
    expire_after         = "P365D"
    notify_before_expiry = "P29D"
  }
}

resource "azurerm_role_assignment" "examplea" {
  scope                = azurerm_key_vault.examplea.id
  role_definition_name = "Key Vault Crypto Service Encryption User"
  principal_id         = azurerm_user_assigned_identity.examplea.principal_id
}
