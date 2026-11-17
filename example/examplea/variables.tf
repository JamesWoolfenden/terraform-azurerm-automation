variable "name" {
  description = "Name used for all example resources"
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{5,23}$", var.name))
    error_message = "name must be 6-24 lowercase letters and digits, starting with a letter."
  }
}

variable "location" {
  description = "Azure region"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]+$", var.location))
    error_message = "location must be an Azure region name such as uksouth."
  }
}

variable "expiration_date" {
  description = "Expiry date for the CMKs (RFC3339)"
  type        = string

  validation {
    condition     = can(formatdate("YYYY", var.expiration_date))
    error_message = "expiration_date must be an RFC3339 timestamp."
  }
}

variable "tags" {
  description = "Tags to apply"
  type        = map(string)
  default     = {}

  validation {
    condition     = alltrue([for k, v in var.tags : length(k) <= 512 && length(v) <= 256])
    error_message = "Tag names must be at most 512 characters and tag values at most 256 characters."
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
