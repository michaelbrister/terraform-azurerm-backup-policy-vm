variable "name" {
  description = "Stable Azure resource name."
  type        = string
  nullable    = false
  validation {
    condition     = can(regex("^[a-zA-Z0-9][a-zA-Z0-9_.-]{0,99}$", var.name)) && !endswith(var.name, ".")
    error_message = "Use up to 100 letters, digits, underscores, periods or hyphens. Start with a letter or digit and do not end with a period."
  }
}

variable "resource_group_name" {
  description = "Resource group containing the Recovery Services vault."
  type        = string
  nullable    = false
}

variable "recovery_vault_name" {
  description = "Existing Recovery Services vault name."
  type        = string
  nullable    = false
}

variable "policy_type" {
  description = "Standard V1 or enhanced V2 backup."
  type        = string
  default     = "V2"
  nullable    = false
  validation {
    condition     = contains(["V1", "V2"], var.policy_type)
    error_message = "Select V1 or V2."
  }
}

variable "timezone" {
  description = "Backup time zone as accepted by Azure Backup."
  type        = string
  default     = "UTC"
  nullable    = false
}

variable "time" {
  description = "Start time in the selected timezone."
  type        = string
  default     = "02:00"
  nullable    = false
  validation {
    condition     = can(regex("^([01][0-9]|2[0-3]):(00|30)$", var.time))
    error_message = "Use 24-hour time on the hour or half hour."
  }
}

variable "weekly_only" {
  description = "Run once per week on the retention weekday."
  type        = bool
  default     = false
  nullable    = false
  validation {
    condition     = !var.weekly_only || (var.policy_type == "V1" && var.retention.weeks != null && var.hourly == null)
    error_message = "Weekly-only backup requires V1, weekly retention and no hourly schedule."
  }
}

variable "hourly" {
  description = "Optional enhanced backup interval and window in hours."
  type        = object({ interval = number, duration = optional(number, 24) })
  default     = null
  validation {
    condition = var.hourly == null ? true : try(var.policy_type == "V2" && contains([4, 6, 8, 12], var.hourly.interval) &&
    var.hourly.duration >= var.hourly.interval && var.hourly.duration <= 24 && var.hourly.duration % var.hourly.interval == 0, false)
    error_message = "Use V2 and a 4, 6, 8 or 12 hour interval with a matching multiple up to 24 hours."
  }
}

variable "retention" {
  description = "Number of restore points to retain at each frequency. Daily retention is unused in weekly-only mode."
  type = object({
    days    = optional(number, 30)
    weeks   = optional(number)
    months  = optional(number)
    years   = optional(number)
    weekday = optional(string, "Sunday")
  })
  default  = {}
  nullable = false
  validation {
    condition = (contains(["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"], var.retention.weekday) &&
    var.retention.days >= 7 && alltrue([for n in [var.retention.days, var.retention.weeks, var.retention.months, var.retention.years] : n == null ? true : n >= 1 && n <= 9999 && floor(n) == n]))
    error_message = "Use a valid weekday and 1-9999 whole recovery points, with at least 7 days of daily retention."
  }
}

variable "instant_restore_days" {
  description = "Snapshot retention. Defaults to 2 days or 5 for weekly backups."
  type        = number
  default     = null
  validation {
    condition = var.instant_restore_days == null ? true : (
      var.weekly_only ? var.instant_restore_days == 5 :
    floor(var.instant_restore_days) == var.instant_restore_days && var.instant_restore_days >= 1 && var.instant_restore_days <= min(var.retention.days, var.policy_type == "V1" ? 5 : 30))
    error_message = "Use 5 days for weekly backups, otherwise 1-5 for V1 or 1-30 for V2, within daily retention."
  }
}
