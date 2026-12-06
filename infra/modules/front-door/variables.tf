variable "name" {
  description = "Base name for the Front Door profile and endpoint."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group containing the Front Door profile."
  type        = string
}

variable "origin_hostname" {
  description = "Container App ingress hostname, without a scheme or path."
  type        = string
}

variable "custom_domain_id" {
  description = "Front Door custom domain resource ID to associate with the app route."
  type        = string
}

variable "tags" {
  description = "Tags applied to the Front Door profile and endpoint."
  type        = map(string)
  default     = {}
}
