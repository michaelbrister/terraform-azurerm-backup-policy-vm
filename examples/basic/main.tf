provider "azurerm" {
  features {}
}

module "example" {
  source              = "../.."
  resource_group_name = "rg-orders"
  recovery_vault_name = "rsv-orders"
  name                = "policy-orders"
}
