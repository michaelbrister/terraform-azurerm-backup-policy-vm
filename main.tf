resource "azurerm_backup_policy_vm" "this" {
  name                           = var.name
  resource_group_name            = var.resource_group_name
  recovery_vault_name            = var.recovery_vault_name
  policy_type                    = var.policy_type
  timezone                       = var.timezone
  instant_restore_retention_days = coalesce(var.instant_restore_days, var.weekly_only ? 5 : 2)
  backup {
    frequency     = local.frequency
    time          = var.time
    weekdays      = var.weekly_only ? [var.retention.weekday] : null
    hour_interval = try(var.hourly.interval, null)
    hour_duration = try(var.hourly.duration, null)
  }
  dynamic "retention_daily" {
    for_each = var.weekly_only ? [] : [var.retention.days]
    content { count = retention_daily.value }
  }
  dynamic "retention_weekly" {
    for_each = var.retention.weeks[*]
    content {
      count    = retention_weekly.value
      weekdays = [var.retention.weekday]
    }
  }
  dynamic "retention_monthly" {
    for_each = var.retention.months[*]
    content {
      count    = retention_monthly.value
      weekdays = [var.retention.weekday]
      weeks    = ["First"]
    }
  }
  dynamic "retention_yearly" {
    for_each = var.retention.years[*]
    content {
      count    = retention_yearly.value
      weekdays = [var.retention.weekday]
      weeks    = ["First"]
      months   = ["January"]
    }
  }
}
