resource "azurerm_private_dns_zone" "examplea" {
  for_each            = local.private_dns_zones
  name                = each.value
  resource_group_name = azurerm_resource_group.examplea.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "examplea" {
  for_each              = local.private_dns_zones
  name                  = "${var.name}-${each.key}"
  private_dns_zone_name = azurerm_private_dns_zone.examplea[each.key].name
  resource_group_name   = azurerm_resource_group.examplea.name
  virtual_network_id    = azurerm_virtual_network.examplea.id
}
