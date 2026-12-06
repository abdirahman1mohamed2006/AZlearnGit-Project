variable "name" {
  description = "Globally unique registry name, containing 5 to 50 alphanumeric characters."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group containing the registry."
  type        = string
}

variable "location" {
  description = "Azure region for the registry."
  type        = string
}

variable "sku" {
  description = "Container registry SKU: Basic, Standard, or Premium."
  type        = string
  default     = "Basic"
}

variable "tags" {
  description = "Tags applied to the registry."
  type        = map(string)
  default     = {}
}
