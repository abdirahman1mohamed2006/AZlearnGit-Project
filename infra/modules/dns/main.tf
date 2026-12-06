data "azurerm_dns_zone" "this" {
  name                = var.zone_name
  resource_group_name = var.resource_group_name
}

resource "azurerm_cdn_frontdoor_custom_domain" "this" {
  name                     = "apex-domain"
  cdn_frontdoor_profile_id = var.front_door_profile_id
  dns_zone_id              = data.azurerm_dns_zone.this.id
  host_name                = data.azurerm_dns_zone.this.name

  tls {
    certificate_type    = "ManagedCertificate"
    minimum_tls_version = "TLS12"
  }
}

resource "azurerm_dns_txt_record" "validation" {
  name                = "_dnsauth"
  zone_name           = data.azurerm_dns_zone.this.name
  resource_group_name = data.azurerm_dns_zone.this.resource_group_name
  ttl                 = 3600

  record {
    value = azurerm_cdn_frontdoor_custom_domain.this.validation_token
  }
}

resource "azurerm_dns_a_record" "apex" {
  name                = "@"
  zone_name           = data.azurerm_dns_zone.this.name
  resource_group_name = data.azurerm_dns_zone.this.resource_group_name
  ttl                 = 300
  target_resource_id  = var.front_door_endpoint_id
}