variable "automation_account" {
  description = "Core settings for the Automation Account"
  type = object({
    name                = string
    resource_group_name = string
    location            = string
    sku_name            = optional(string, "Basic")
  })

  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9-]{4,48}[a-zA-Z0-9]$", var.automation_account.name))
    error_message = "automation_account.name must be 6-50 letters, digits and hyphens, starting with a letter and ending with a letter or digit."
  }

  validation {
    condition     = contains(["Basic", "Free"], var.automation_account.sku_name)
    error_message = "automation_account.sku_name must be Basic or Free."
  }
}

variable "tags" {
  description = "Tags to apply to the Automation Account and runbooks"
  type        = map(string)
  default     = {}

  validation {
    condition     = alltrue([for k, v in var.tags : length(k) <= 512 && length(v) <= 256])
    error_message = "Tag names must be at most 512 characters and tag values at most 256 characters."
  }
}

variable "public_network_access_enabled" {
  description = "Allow access to the account from the public internet. Use private endpoints instead."
  type        = bool
  default     = false
}

variable "local_authentication_enabled" {
  description = "Allow local (shared key / webhook-style) authentication. Disable to force Entra ID."
  type        = bool
  default     = false
}

variable "identity" {
  description = "Managed identity for the account. A UserAssigned identity is needed for customer managed key encryption."
  type = object({
    type         = optional(string, "SystemAssigned")
    identity_ids = optional(list(string))
  })
  default = {}

  validation {
    condition     = var.identity == null || contains(["SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"], try(var.identity.type, ""))
    error_message = "identity.type must be SystemAssigned, UserAssigned or \"SystemAssigned, UserAssigned\"."
  }
}

variable "encryption" {
  description = "Customer managed key (CMK) encryption for the account"
  type = object({
    key_vault_key_id          = string
    user_assigned_identity_id = optional(string)
  })
  default = null

  validation {
    condition     = var.encryption == null || can(regex("^https://", try(var.encryption.key_vault_key_id, "")))
    error_message = "encryption.key_vault_key_id must be a Key Vault key URL."
  }
}

variable "variables_bool" {
  description = "bool automation variables keyed by name. Encrypted by default."
  type = map(object({
    value       = bool
    description = optional(string)
    encrypted   = optional(bool, true)
  }))
  default = {}

  validation {
    condition     = alltrue([for k in keys(var.variables_bool) : can(regex("^[a-zA-Z0-9_. -]{1,128}$", k))])
    error_message = "Automation variable names must be 1-128 characters."
  }
}

variable "variables_datetime" {
  description = "datetime automation variables keyed by name. Encrypted by default."
  type = map(object({
    value       = string
    description = optional(string)
    encrypted   = optional(bool, true)
  }))
  default = {}

  validation {
    condition     = alltrue([for k in keys(var.variables_datetime) : can(regex("^[a-zA-Z0-9_. -]{1,128}$", k))])
    error_message = "Automation variable names must be 1-128 characters."
  }

  validation {
    condition     = alltrue([for v in values(var.variables_datetime) : can(formatdate("YYYY", v.value))])
    error_message = "variables_datetime values must be RFC3339 timestamps."
  }
}

variable "variables_int" {
  description = "int automation variables keyed by name. Encrypted by default."
  type = map(object({
    value       = number
    description = optional(string)
    encrypted   = optional(bool, true)
  }))
  default = {}

  validation {
    condition     = alltrue([for k in keys(var.variables_int) : can(regex("^[a-zA-Z0-9_. -]{1,128}$", k))])
    error_message = "Automation variable names must be 1-128 characters."
  }

  validation {
    condition     = alltrue([for v in values(var.variables_int) : floor(v.value) == v.value])
    error_message = "variables_int values must be whole numbers."
  }
}

variable "variables_string" {
  description = "string automation variables keyed by name. Encrypted by default."
  type = map(object({
    value       = string
    description = optional(string)
    encrypted   = optional(bool, true)
  }))
  default = {}

  validation {
    condition     = alltrue([for k in keys(var.variables_string) : can(regex("^[a-zA-Z0-9_. -]{1,128}$", k))])
    error_message = "Automation variable names must be 1-128 characters."
  }
}

variable "runbooks" {
  description = "Runbooks keyed by name, with inline content"
  type = map(object({
    runbook_type             = optional(string, "PowerShell72")
    description              = optional(string)
    content                  = string
    log_progress             = optional(bool, true)
    log_verbose              = optional(bool, false)
    log_activity_trace_level = optional(number, 9)
  }))
  default = {}

  validation {
    condition = alltrue([for r in values(var.runbooks) : contains(
      ["Graph", "GraphPowerShell", "GraphPowerShellWorkflow", "PowerShell", "PowerShell72", "PowerShellWorkflow", "Python3", "Python2", "Script"],
      r.runbook_type
    )])
    error_message = "runbook_type must be a supported Automation runbook type."
  }
}

variable "diagnostic_setting" {
  description = "Send Automation Account job logs, streams and metrics to Log Analytics and/or a storage account"
  type = object({
    name                       = optional(string, "diagnostics")
    log_analytics_workspace_id = optional(string)
    storage_account_id         = optional(string)
  })

  validation {
    condition     = try(var.diagnostic_setting.log_analytics_workspace_id, null) != null || try(var.diagnostic_setting.storage_account_id, null) != null
    error_message = "diagnostic_setting needs a log_analytics_workspace_id or storage_account_id."
  }
}
