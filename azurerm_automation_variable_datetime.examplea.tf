resource "azurerm_automation_variable_datetime" "examplea" {
  for_each                = var.variables_datetime
  name                    = each.key
  resource_group_name     = azurerm_automation_account.examplea.resource_group_name
  automation_account_name = azurerm_automation_account.examplea.name
  description             = each.value.description
  value                   = each.value.value
  encrypted               = each.value.encrypted
}
