output "state_resource_group_name" {
  description = "Resource group containing the Terraform state storage account."
  value       = azurerm_resource_group.state.name
}

output "workload_resource_group_name" {
  description = "Resource group where the workload is deployed."
  value       = azurerm_resource_group.workload.name
}

output "state_storage_account_name" {
  description = "Storage account to use for the workload Terraform backend."
  value       = azurerm_storage_account.state.name
}

output "state_container_name" {
  description = "Blob container to use for the workload Terraform backend."
  value       = azurerm_storage_container.state.name
}

output "deployment_client_id" {
  description = "Client ID of the GitHub Actions deployment identity."
  value       = azurerm_user_assigned_identity.deployment.client_id
}

output "tenant_id" {
  description = "Azure tenant ID for GitHub Actions authentication."
  value       = data.azurerm_client_config.current.tenant_id
}

output "subscription_id" {
  description = "Azure subscription ID for GitHub Actions authentication."
  value       = var.subscription_id
}
