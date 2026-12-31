output "id" {
  description = "Azure resource ID."
  value       = azurerm_backup_policy_vm.this.id
}

output "name" {
  description = "Policy name."
  value       = azurerm_backup_policy_vm.this.name
}

output "recovery_vault_name" {
  description = "Owning vault."
  value       = azurerm_backup_policy_vm.this.recovery_vault_name
}
