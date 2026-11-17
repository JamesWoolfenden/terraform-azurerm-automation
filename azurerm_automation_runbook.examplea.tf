resource "azurerm_automation_runbook" "examplea" {
  for_each                 = var.runbooks
  name                     = each.key
  location                 = azurerm_automation_account.examplea.location
  resource_group_name      = azurerm_automation_account.examplea.resource_group_name
  automation_account_name  = azurerm_automation_account.examplea.name
  runbook_type             = each.value.runbook_type
  description              = each.value.description
  content                  = each.value.content
  log_progress             = each.value.log_progress
  log_verbose              = each.value.log_verbose
  log_activity_trace_level = each.value.log_activity_trace_level
  tags                     = var.tags
}
