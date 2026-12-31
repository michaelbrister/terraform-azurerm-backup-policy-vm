variables {
  resource_group_name = "rg-orders"
  recovery_vault_name = "rsv-orders"
  name                = "policy-orders"
}
run "valid" {
  command = plan
}
run "reject_hourly" {
  command = plan
  variables { hourly = { interval = 6, duration = 11 } }
  expect_failures = [var.hourly]
}
run "reject_time" {
  command = plan
  variables { time = "25:30" }
  expect_failures = [var.time]
}
run "reject_retention" {
  command = plan
  variables { retention = { days = 5 } }
  expect_failures = [var.retention]
}
run "reject_weekly_only" {
  command = plan
  variables { weekly_only = true }
  expect_failures = [var.weekly_only]
}
