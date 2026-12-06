output "custom_domain_id" {
  description = "Front Door custom domain ID, after creating its DNS validation record."
  value       = azurerm_cdn_frontdoor_custom_domain.this.id
  depends_on  = [azurerm_dns_txt_record.validation]
}

output "hostname" {
  description = "Apex hostname configured for Front Door."
  value       = data.azurerm_dns_zone.this.name
}
