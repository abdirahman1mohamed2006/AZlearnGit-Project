variable "name" {
  description = "Base name used for the Container App and its supporting resources."
  type        = string
}

variable "location" {
  description = "Azure region for the Container Apps environment and identity."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group containing the module's resources."
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics workspace used by the environment."
  type        = string
}

variable "acr_id" {
  description = "Resource ID of the container registry from which the app pulls images."
  type        = string
}

variable "acr_login_server" {
  description = "Login server of the container registry."
  type        = string
}

variable "image_name" {
  description = "Container image name, also used as the container name."
  type        = string
}

variable "image_tag" {
  description = "Container image tag. An empty string uses the public placeholder image."
  type        = string
  default     = ""
}

variable "container_port" {
  description = "Port on which the application container listens."
  type        = number
}

variable "front_door_backend_cidrs" {
  description = "CIDR ranges allowed to reach the app ingress. An empty list applies no IP restrictions."
  type        = list(string)
}

variable "tags" {
  description = "Tags applied to the module's resources."
  type        = map(string)
  default     = {}
}
