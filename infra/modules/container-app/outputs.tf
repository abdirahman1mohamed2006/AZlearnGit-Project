output "container_app_id" {
  description = "Resource ID of the Container App."
  value       = azurerm_container_app.this.id
}

output "container_app_name" {
  description = "Name of the Container App."
  value       = azurerm_container_app.this.name
}

output "container_app_fqdn" {
  description = "Fully qualified domain name of the Container App ingress."
  value       = azurerm_container_app.this.ingress[0].fqdn
}

output "container_app_environment_id" {
  description = "Resource ID of the Container Apps environment."
  value       = azurerm_container_app_environment.this.id
}

output "identity_id" {
  description = "Resource ID of the app's user-assigned identity."
  value       = azurerm_user_assigned_identity.app.id
}

output "identity_principal_id" {
  description = "Principal ID of the app's user-assigned identity."
  value       = azurerm_user_assigned_identity.app.principal_id
}
