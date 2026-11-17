resource "azurerm_private_endpoint" "vault" {
  name                = "${var.name}-vault"
  location            = azurerm_resource_group.examplea.location
  resource_group_name = azurerm_resource_group.examplea.name
  subnet_id           = azurerm_subnet.endpoints.id

  private_service_connection {
    name                           = "${var.name}-vault"
    private_connection_resource_id = azurerm_key_vault.examplea.id
    subresource_names              = ["vault"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "vault"
    private_dns_zone_ids = [azurerm_private_dns_zone.examplea["vault"].id]
  }
}

resource "azurerm_private_endpoint" "automation" {
  for_each            = toset(["Webhook", "DSCAndHybridWorker"])
  name                = "${var.name}-${lower(each.key)}"
  location            = azurerm_resource_group.examplea.location
  resource_group_name = azurerm_resource_group.examplea.name
  subnet_id           = azurerm_subnet.endpoints.id

  private_service_connection {
    name                           = "${var.name}-${lower(each.key)}"
    private_connection_resource_id = module.automation.automation_account.id
    subresource_names              = [each.key]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "automation"
    private_dns_zone_ids = [azurerm_private_dns_zone.examplea["automation"].id]
  }
}
