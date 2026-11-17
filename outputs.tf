output "automation_account" {
  description = "The Automation Account"
  value       = azurerm_automation_account.examplea
  sensitive   = true
}

output "variables_bool" {
  description = "Boolean automation variables"
  value       = azurerm_automation_variable_bool.examplea
  sensitive   = true
}

output "variables_datetime" {
  description = "Datetime automation variables"
  value       = azurerm_automation_variable_datetime.examplea
  sensitive   = true
}

output "variables_int" {
  description = "Integer automation variables"
  value       = azurerm_automation_variable_int.examplea
  sensitive   = true
}

output "variables_string" {
  description = "String automation variables"
  value       = azurerm_automation_variable_string.examplea
  sensitive   = true
}

output "runbooks" {
  description = "Automation runbooks"
  value       = azurerm_automation_runbook.examplea
}

output "diagnostic_setting" {
  description = "The diagnostic setting for the Automation Account"
  value       = azurerm_monitor_diagnostic_setting.examplea
}
