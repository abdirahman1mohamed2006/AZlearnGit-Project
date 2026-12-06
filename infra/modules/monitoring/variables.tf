variable "name" {
  description = "Base name for the Log Analytics workspace."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group containing the workspace."
  type        = string
}

variable "location" {
  description = "Azure region for the workspace."
  type        = string
}

variable "retention_in_days" {
  description = "Number of days to retain workspace data."
  type        = number
  default     = 30
}

variable "tags" {
  description = "Tags applied to the workspace."
  type        = map(string)
  default     = {}
}
