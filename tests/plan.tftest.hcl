mock_provider "azurerm" {}
variables {
  resource_group_name = "rg-orders"
  recovery_vault_name = "rsv-orders"
  name                = "policy-orders"
}
run "defaults" {
  command = plan
  assert {
    condition     = one(azurerm_backup_policy_vm.this.backup).frequency == "Daily" && one(azurerm_backup_policy_vm.this.retention_daily).count == 30
    error_message = "Unexpected defaults configuration."
  }
}
run "complete" {
  command = plan
  variables {
    retention = { days = 30, weeks = 8, months = 12, years = 3 }
    hourly    = { interval = 8 }
  }
  assert {
    condition     = one(azurerm_backup_policy_vm.this.backup).hour_interval == 8 && one(azurerm_backup_policy_vm.this.retention_monthly).count == 12 && one(azurerm_backup_policy_vm.this.retention_yearly).count == 3
    error_message = "Unexpected complete configuration."
  }
}
run "weekly" {
  command = plan
  variables {
    policy_type = "V1"
    weekly_only = true
    retention   = { weeks = 8 }
  }
  assert {
    condition     = length(azurerm_backup_policy_vm.this.retention_daily) == 0 && azurerm_backup_policy_vm.this.instant_restore_retention_days == 5
    error_message = "Unexpected weekly configuration."
  }
}
