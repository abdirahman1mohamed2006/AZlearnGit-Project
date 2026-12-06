locals {
  use_placeholder = var.image_tag == ""
  image           = local.use_placeholder ? "mcr.microsoft.com/k8se/quickstart:latest" : "${var.acr_login_server}/${var.image_name}:${var.image_tag}"
  target_port     = local.use_placeholder ? 80 : var.container_port
}

# ENVIRONMENT (≈ ECS cluster). No VNet needed: there's nothing private to reach.
resource "azurerm_container_app_environment" "this" {
  name                       = "cae-${var.name}"
  location                   = var.location
  resource_group_name        = var.resource_group_name
  log_analytics_workspace_id = var.log_analytics_workspace_id
  tags                       = var.tags
}

# IDENTITY (≈ IAM role)
resource "azurerm_user_assigned_identity" "app" {
  name                = "id-${var.name}-app"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

# RBAC (≈ policy attachment): pull-only, on this registry only
resource "azurerm_role_assignment" "acr_pull" {
  scope                = var.acr_id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_user_assigned_identity.app.principal_id
}

# CONTAINER APP (≈ ECS task definition + service)
resource "azurerm_container_app" "this" {
  name                         = "ca-${var.name}"
  container_app_environment_id = azurerm_container_app_environment.this.id
  resource_group_name          = var.resource_group_name
  revision_mode                = "Single"
  tags                         = var.tags

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.app.id]
  }

  registry {
    server   = var.acr_login_server
    identity = azurerm_user_assigned_identity.app.id
  }

  # Front Door IP ranges are shared; they do not identify a specific Front Door.
  ingress {
    external_enabled           = true
    target_port                = local.target_port
    allow_insecure_connections = false

    dynamic "ip_security_restriction" {
      for_each = var.front_door_backend_cidrs
      content {
        name             = "afd-${ip_security_restriction.key}"
        action           = "Allow"
        ip_address_range = ip_security_restriction.value
      }
    }

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  template {
    # Stateless, so it's safe to scale out
    min_replicas = 1
    max_replicas = 3

    container {
      name   = var.image_name
      image  = local.image
      cpu    = 0.25
      memory = "0.5Gi"

      liveness_probe {
        transport = "TCP"
        port      = local.target_port
      }
    }

    http_scale_rule {
      name                = "http"
      concurrent_requests = "50"
    }
  }

  depends_on = [azurerm_role_assignment.acr_pull]
}