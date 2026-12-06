variable "subscription_id" {
  description = "Azure subscription ID containing the workload resource group."
  type        = string
}

variable "resource_group_name" {
  description = "Existing workload resource group authorized by the bootstrap configuration."
  type        = string
}

variable "name" {
  description = "Base name for the workload resources."
  type        = string
}

variable "registry_name" {
  description = "Globally unique Azure Container Registry name, using 5 to 50 alphanumeric characters."
  type        = string
}

variable "image_name" {
  description = "Application image name, also used as the container name."
  type        = string
}

variable "image_tag" {
  description = "Application image tag. An empty string uses the public placeholder image."
  type        = string
  default     = ""
}

variable "container_port" {
  description = "Port on which the application container listens."
  type        = number
}

variable "front_door_backend_cidrs" {
  description = "Front Door backend CIDR ranges allowed by the app ingress. An empty list applies no IP restrictions."
  type        = list(string)
}

variable "dns_zone_name" {
  description = "Existing Azure DNS zone to use as the app's apex domain."
  type        = string
  default     = "labs.abdirahman.forum"
}

variable "dns_resource_group_name" {
  description = "Resource group containing the DNS zone; null uses the workload resource group."
  type        = string
  default     = "rg-lgb-prod"
}

variable "tags" {
  description = "Tags applied to workload resources."
  type        = map(string)
  default     = {}
}
