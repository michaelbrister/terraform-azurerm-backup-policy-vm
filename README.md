# Azure VM backup policy

Use with a Recovery Services vault. Defaults to an enhanced V2 daily backup at 02:00 UTC and 30 days of retention. Set hourly to use a V2 intraday schedule. Set weekly_only with V1 to schedule weekly backups. Longer retention keeps the first selected weekday of each month and January. Policy creation alone does not enroll VMs.

See [basic](examples/basic) and [complete](examples/complete) for usage. Replace sample IDs, dates and names before deployment. The caller configures AzureRM and the target subscription. Run `make check` for TFLint, Trivy, formatting, documentation drift, offline Terratests, mocked Terraform plans and example validation. Run `make docs` after interface changes. Tests never deploy resources.

## Usage

Place the calling root beside this module, configure AzureRM there and replace the sample values.

```hcl
module "backup_policy_vm" {
  source              = "../terraform-azurerm-backup-policy-vm"
  resource_group_name = "rg-orders"
  recovery_vault_name = "rsv-orders"
  name                = "policy-orders"
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_backup_policy_vm.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/backup_policy_vm) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_hourly"></a> [hourly](#input\_hourly) | Optional enhanced backup interval and window in hours. | `object({ interval = number, duration = optional(number, 24) })` | `null` | no |
| <a name="input_instant_restore_days"></a> [instant\_restore\_days](#input\_instant\_restore\_days) | Snapshot retention. Defaults to 2 days or 5 for weekly backups. | `number` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Stable Azure resource name. | `string` | n/a | yes |
| <a name="input_policy_type"></a> [policy\_type](#input\_policy\_type) | Standard V1 or enhanced V2 backup. | `string` | `"V2"` | no |
| <a name="input_recovery_vault_name"></a> [recovery\_vault\_name](#input\_recovery\_vault\_name) | Existing Recovery Services vault name. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group containing the Recovery Services vault. | `string` | n/a | yes |
| <a name="input_retention"></a> [retention](#input\_retention) | Number of restore points to retain at each frequency. Daily retention is unused in weekly-only mode. | <pre>object({<br/>    days    = optional(number, 30)<br/>    weeks   = optional(number)<br/>    months  = optional(number)<br/>    years   = optional(number)<br/>    weekday = optional(string, "Sunday")<br/>  })</pre> | `{}` | no |
| <a name="input_time"></a> [time](#input\_time) | Start time in the selected timezone. | `string` | `"02:00"` | no |
| <a name="input_timezone"></a> [timezone](#input\_timezone) | Backup time zone as accepted by Azure Backup. | `string` | `"UTC"` | no |
| <a name="input_weekly_only"></a> [weekly\_only](#input\_weekly\_only) | Run once per week on the retention weekday. | `bool` | `false` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Azure resource ID. |
| <a name="output_name"></a> [name](#output\_name) | Policy name. |
| <a name="output_recovery_vault_name"></a> [recovery\_vault\_name](#output\_recovery\_vault\_name) | Owning vault. |
<!-- END_TF_DOCS -->