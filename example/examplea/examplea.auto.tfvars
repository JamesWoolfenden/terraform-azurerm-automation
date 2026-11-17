name            = "pikeautomation"
location        = "uksouth"
expiration_date = "2027-12-31T00:00:00Z"

variables_bool = {
  maintenance_mode = {
    value       = false
    description = "Pause scheduled jobs"
  }
}

variables_datetime = {
  last_patch_run = {
    value = "2026-11-01T00:00:00Z"
  }
}

variables_int = {
  max_parallel_jobs = {
    value = 4
  }
}

variables_string = {
  target_resource_group = {
    value = "workloads"
  }
}

runbooks = {
  hello = {
    description = "Example runbook"
    content     = "Write-Output 'hello'"
  }
}

tags = {
  createdby = "terraform"
  module    = "terraform-azurerm-automation"
}
