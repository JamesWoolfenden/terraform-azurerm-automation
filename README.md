# terraform-azurerm-automation

[![Build Status](https://github.com/JamesWoolfenden/terraform-azurerm-automation/workflows/Verify/badge.svg?branch=main)](https://github.com/JamesWoolfenden/terraform-azurerm-automation)
[![Latest Release](https://img.shields.io/github/release/JamesWoolfenden/terraform-azurerm-automation.svg)](https://github.com/JamesWoolfenden/terraform-azurerm-automation/releases/latest)
[![GitHub tag (latest SemVer)](https://img.shields.io/github/tag/JamesWoolfenden/terraform-azurerm-automation.svg?label=latest)](https://github.com/JamesWoolfenden/terraform-azurerm-automation/releases/latest)
![Terraform Version](https://img.shields.io/badge/tf-%3E%3D1.5.0-blue.svg)
[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)

Terraform module for an Azure Automation Account with secure defaults: no public network access, local authentication disabled, managed identity, optional customer managed key encryption, encrypted automation variables (bool, datetime, int and string), optional runbooks and diagnostic logs sent to Log Analytics or storage.

---

It's 100% Open Source and licensed under the [APACHE2](LICENSE).

## Usage

Include this repository as a module in your existing Terraform code:

```hcl
module "automation" {
  source  = "JamesWoolfenden/automation/azurerm"
  version = "0.0.1"

  automation_account = {
    name                = "my-automation"
    resource_group_name = "my-rg"
    location            = "uksouth"
  }

  identity = {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.automation.id]
  }

  encryption = {
    key_vault_key_id          = azurerm_key_vault_key.automation.id
    user_assigned_identity_id = azurerm_user_assigned_identity.automation.id
  }

  variables_string = {
    target_resource_group = {
      value = "workloads"
    }
  }

  diagnostic_setting = {
    log_analytics_workspace_id = azurerm_log_analytics_workspace.example.id
  }
}
```

The example in the **examplea** folder creates the supporting resources (resource group, network, Key Vault, identity, private endpoints, Log Analytics) needed to deploy the module securely.

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

No requirements.

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_automation_account.examplea](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/automation_account) | resource |
| [azurerm_automation_runbook.examplea](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/automation_runbook) | resource |
| [azurerm_automation_variable_bool.examplea](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/automation_variable_bool) | resource |
| [azurerm_automation_variable_datetime.examplea](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/automation_variable_datetime) | resource |
| [azurerm_automation_variable_int.examplea](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/automation_variable_int) | resource |
| [azurerm_automation_variable_string.examplea](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/automation_variable_string) | resource |
| [azurerm_monitor_diagnostic_setting.examplea](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/monitor_diagnostic_setting) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_automation_account"></a> [automation\_account](#input\_automation\_account) | Core settings for the Automation Account | <pre>object({<br/>    name                = string<br/>    resource_group_name = string<br/>    location            = string<br/>    sku_name            = optional(string, "Basic")<br/>  })</pre> | n/a | yes |
| <a name="input_diagnostic_setting"></a> [diagnostic\_setting](#input\_diagnostic\_setting) | Send Automation Account job logs, streams and metrics to Log Analytics and/or a storage account | <pre>object({<br/>    name                       = optional(string, "diagnostics")<br/>    log_analytics_workspace_id = optional(string)<br/>    storage_account_id         = optional(string)<br/>  })</pre> | n/a | yes |
| <a name="input_encryption"></a> [encryption](#input\_encryption) | Customer managed key (CMK) encryption for the account | <pre>object({<br/>    key_vault_key_id          = string<br/>    user_assigned_identity_id = optional(string)<br/>  })</pre> | `null` | no |
| <a name="input_identity"></a> [identity](#input\_identity) | Managed identity for the account. A UserAssigned identity is needed for customer managed key encryption. | <pre>object({<br/>    type         = optional(string, "SystemAssigned")<br/>    identity_ids = optional(list(string))<br/>  })</pre> | `{}` | no |
| <a name="input_local_authentication_enabled"></a> [local\_authentication\_enabled](#input\_local\_authentication\_enabled) | Allow local (shared key / webhook-style) authentication. Disable to force Entra ID. | `bool` | `false` | no |
| <a name="input_public_network_access_enabled"></a> [public\_network\_access\_enabled](#input\_public\_network\_access\_enabled) | Allow access to the account from the public internet. Use private endpoints instead. | `bool` | `false` | no |
| <a name="input_runbooks"></a> [runbooks](#input\_runbooks) | Runbooks keyed by name, with inline content | <pre>map(object({<br/>    runbook_type             = optional(string, "PowerShell72")<br/>    description              = optional(string)<br/>    content                  = string<br/>    log_progress             = optional(bool, true)<br/>    log_verbose              = optional(bool, false)<br/>    log_activity_trace_level = optional(number, 9)<br/>  }))</pre> | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags to apply to the Automation Account and runbooks | `map(string)` | `{}` | no |
| <a name="input_variables_bool"></a> [variables\_bool](#input\_variables\_bool) | bool automation variables keyed by name. Encrypted by default. | <pre>map(object({<br/>    value       = bool<br/>    description = optional(string)<br/>    encrypted   = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_variables_datetime"></a> [variables\_datetime](#input\_variables\_datetime) | datetime automation variables keyed by name. Encrypted by default. | <pre>map(object({<br/>    value       = string<br/>    description = optional(string)<br/>    encrypted   = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_variables_int"></a> [variables\_int](#input\_variables\_int) | int automation variables keyed by name. Encrypted by default. | <pre>map(object({<br/>    value       = number<br/>    description = optional(string)<br/>    encrypted   = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_variables_string"></a> [variables\_string](#input\_variables\_string) | string automation variables keyed by name. Encrypted by default. | <pre>map(object({<br/>    value       = string<br/>    description = optional(string)<br/>    encrypted   = optional(bool, true)<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_automation_account"></a> [automation\_account](#output\_automation\_account) | The Automation Account |
| <a name="output_diagnostic_setting"></a> [diagnostic\_setting](#output\_diagnostic\_setting) | The diagnostic setting for the Automation Account |
| <a name="output_runbooks"></a> [runbooks](#output\_runbooks) | Automation runbooks |
| <a name="output_variables_bool"></a> [variables\_bool](#output\_variables\_bool) | Boolean automation variables |
| <a name="output_variables_datetime"></a> [variables\_datetime](#output\_variables\_datetime) | Datetime automation variables |
| <a name="output_variables_int"></a> [variables\_int](#output\_variables\_int) | Integer automation variables |
| <a name="output_variables_string"></a> [variables\_string](#output\_variables\_string) | String automation variables |
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->

## Policy

This is the policy required to build this project:

<!-- BEGINNING OF PRE-COMMIT-PIKE DOCS HOOK -->
The Terraform resource required is:

```golang

# apply role — full permissions for terraform apply
# Bind this role to the applier SA on protected branches only.
resource "azurerm_role_definition" "terraform_pike" {
  role_definition_id = local.apply_uuid
  name               = "terraform_pike"
  scope              = data.azurerm_subscription.primary.id

  permissions {
    actions     = ["Microsoft.Automation/automationAccounts/delete",
    "Microsoft.Automation/automationAccounts/read",
    "Microsoft.Automation/automationAccounts/runbooks/delete",
    "Microsoft.Automation/automationAccounts/runbooks/operationResults/read",
    "Microsoft.Automation/automationAccounts/runbooks/read",
    "Microsoft.Automation/automationAccounts/runbooks/write",
    "Microsoft.Automation/automationAccounts/variables/delete",
    "Microsoft.Automation/automationAccounts/variables/read",
    "Microsoft.Automation/automationAccounts/variables/write",
    "Microsoft.Automation/automationAccounts/write",
    "Microsoft.Insights/DiagnosticSettings/Delete",
    "Microsoft.Insights/DiagnosticSettings/Read",
    "Microsoft.Insights/DiagnosticSettings/Write",
    "Microsoft.Resources/subscriptions/resourceGroups/read"]
    not_actions = []
  }

  assignable_scopes = [data.azurerm_subscription.primary.id]
}

# plan role — read-only permissions for terraform plan
# Bind this role to the planner SA on all branches.
resource "azurerm_role_definition" "terraform_pike_plan" {
  role_definition_id = local.plan_uuid
  name               = "terraform_pike_plan"
  scope              = data.azurerm_subscription.primary.id

  permissions {
    actions     = ["Microsoft.Automation/automationAccounts/read",
    "Microsoft.Automation/automationAccounts/runbooks/operationResults/read",
    "Microsoft.Automation/automationAccounts/runbooks/read",
    "Microsoft.Automation/automationAccounts/variables/read",
    "Microsoft.Insights/DiagnosticSettings/Read",
    "Microsoft.Resources/subscriptions/resourceGroups/read"]
    not_actions = []
  }

  assignable_scopes = [data.azurerm_subscription.primary.id]
}

locals {
  apply_uuid = uuid()
  plan_uuid  = uuid()
}

data "azurerm_subscription" "primary" {}


```
<!-- END OF PRE-COMMIT-PIKE DOCS HOOK -->

## Related Projects

Check out these related projects.

- [terraform-azurerm-acr](https://github.com/jameswoolfenden/terraform-azurerm-acr) - Azure Container Registry

## Help

**Got a question?**

File a GitHub [issue](https://github.com/JamesWoolfenden/terraform-azurerm-automation/issues).

## Contributing

### Bug Reports & Feature Requests

Please use the [issue tracker](https://github.com/JamesWoolfenden/terraform-azurerm-automation/issues) to report any bugs or file feature requests.

## Copyrights

Copyright © 2026 James Woolfenden

## License

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

See [LICENSE](LICENSE) for full details.

Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements. See the NOTICE file
distributed with this work for additional information
regarding copyright ownership. The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License. You may obtain a copy of the License at

<https://www.apache.org/licenses/LICENSE-2.0>

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied. See the License for the
specific language governing permissions and limitations
under the License.

### Contributors

[![James Woolfenden][jameswoolfenden_avatar]][jameswoolfenden_homepage]<br/>[James Woolfenden][jameswoolfenden_homepage]

[jameswoolfenden_homepage]: https://github.com/jameswoolfenden
[jameswoolfenden_avatar]: https://github.com/jameswoolfenden.png?size=150
