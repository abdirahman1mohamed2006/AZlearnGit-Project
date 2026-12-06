data "azurerm_resource_group" "workload" {
  name = var.resource_group_name
}

module "monitoring" {
  source = ".\\modules\\monitoring"

  name                = var.name
  resource_group_name = data.azurerm_resource_group.workload.name
  location            = data.azurerm_resource_group.workload.location
  tags                = var.tags
}

module "container_registry" {
  source = ".\\modules\\container-registry"

  name                = var.registry_name
  resource_group_name = data.azurerm_resource_group.workload.name
  location            = data.azurerm_resource_group.workload.location
  tags                = var.tags
}

module "container_app" {
  source = ".\\modules\\container-app"

  name                       = var.name
  resource_group_name        = data.azurerm_resource_group.workload.name
  location                   = data.azurerm_resource_group.workload.location
  log_analytics_workspace_id = module.monitoring.workspace_id
  acr_id                     = module.container_registry.id
  acr_login_server           = module.container_registry.login_server
  image_name                 = var.image_name
  image_tag                  = var.image_tag
  container_port             = var.container_port
  front_door_backend_cidrs   = var.front_door_backend_cidrs
  tags                       = var.tags
}

module "front_door" {
  source = ".\\modules\\front-door"

  name                = var.name
  resource_group_name = data.azurerm_resource_group.workload.name
  origin_hostname     = module.container_app.container_app_fqdn
  custom_domain_id    = module.dns.custom_domain_id
  tags                = var.tags
}

module "dns" {
  source = ".\\modules\\dns"

  zone_name              = var.dns_zone_name
  resource_group_name    = coalesce(var.dns_resource_group_name, data.azurerm_resource_group.workload.name)
  front_door_profile_id  = module.front_door.profile_id
  front_door_endpoint_id = module.front_door.endpoint_id
}