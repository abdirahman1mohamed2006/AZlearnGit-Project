output "profile_id" {
  description = "Resource ID of the Front Door profile."
  value       = azurerm_cdn_frontdoor_profile.this.id
}

output "profile_resource_guid" {
  description = "Front Door profile ID sent in the X-Azure-FDID request header."
  value       = azurerm_cdn_frontdoor_profile.this.resource_guid
}

output "endpoint_hostname" {
  description = "Public hostname of the Front Door endpoint."
  value       = azurerm_cdn_frontdoor_endpoint.this.host_name
}

output "endpoint_id" {
  description = "Endpoint resource ID after the custom domain is associated."
  value       = azurerm_cdn_frontdoor_endpoint.this.id
  depends_on  = [azurerm_cdn_frontdoor_custom_domain_association.this]
}

output "endpoint_url" {
  description = "HTTPS URL of the Front Door endpoint."
  value       = "https://${azurerm_cdn_frontdoor_endpoint.this.host_name}"
}
