output "automation" {
  description = "Everything the automation module returns"
  sensitive   = true
  value       = module.automation
}
