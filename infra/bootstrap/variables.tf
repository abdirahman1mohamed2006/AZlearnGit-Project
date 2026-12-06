variable "subscription_id" {
  description = "Azure subscription ID in which the bootstrap and workload resources reside."
  type        = string
}

variable "name" {
  description = "Base name for the GitHub Actions deployment identity."
  type        = string
  default     = "learngit"
}

variable "location" {
  description = "Azure region for the bootstrap resources."
  type        = string
  default     = "uksouth"
}

variable "state_resource_group_name" {
  description = "Name of the resource group to create for state storage and the deployment identity."
  type        = string
  default     = "rg-learn-git-state"
}

variable "state_storage_account_name" {
  description = "Globally unique state storage account name, using 3 to 24 lowercase letters and digits."
  type        = string
  default     = "abdirahmantfstate01"
}

variable "workload_resource_group_name" {
  description = "Name of the resource group to create for workload resources."
  type        = string
  default     = "rg-learn-git-workload"
  nullable    = false

  validation {
    condition     = length(trimspace(var.workload_resource_group_name)) > 0
    error_message = "The workload resource group name must not be blank."
  }
}

variable "github_oidc_subject" {
  description = "Exact GitHub Actions OIDC subject for the trusted repository and branch or environment."
  type        = string
  default     = "repo:abdirahman1mohamed2006@234959367/AZlearnGit-Project@1483913128:ref:refs/heads/main"
}

variable "dns_zone_name" {
  description = "Existing DNS zone the deployment identity may manage."
  type        = string
  default     = "labs.abdirahman.forum"
}

variable "dns_resource_group_name" {
  description = "Resource group containing the existing DNS zone."
  type        = string
  default     = "rg-lgb-prod"
}

variable "tags" {
  description = "Tags applied to the bootstrap resources."
  type        = map(string)
  default     = {}
}
