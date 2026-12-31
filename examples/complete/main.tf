provider "azurerm" {
  features {}
}

module "example" {
  source              = "../.."
  resource_group_name = "rg-orders"
  recovery_vault_name = "rsv-orders"
  name                = "policy-orders"
  retention           = { days = 30, weeks = 8, months = 12, years = 3 }
  hourly              = { interval = 8 }
}
