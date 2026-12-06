output "front_door_url" {
  description = "Public HTTPS URL for the application."
  value       = module.front_door.endpoint_url
}

output "custom_domain_url" {
  description = "HTTPS URL of the custom apex domain."
  value       = "https://${module.dns.hostname}"
}

output "container_app_fqdn" {
  description = "Container App ingress hostname, used as the Front Door origin."
  value       = module.container_app.container_app_fqdn
}

output "container_registry_login_server" {
  description = "Container registry login server."
  value       = module.container_registry.login_server
}

output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics workspace."
  value       = module.monitoring.workspace_id
}
