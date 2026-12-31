locals {
  frequency = var.weekly_only ? "Weekly" : (var.hourly == null ? "Daily" : "Hourly")
}
