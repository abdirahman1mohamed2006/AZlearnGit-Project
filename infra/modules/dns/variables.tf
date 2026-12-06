variable "zone_name" {
  description = "Name of the existing Azure DNS zone and apex domain."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the existing Azure DNS zone."
  type        = string
}

variable "front_door_profile_id" {
  description = "Resource ID of the Front Door profile."
  type        = string
}

variable "front_door_endpoint_id" {
  description = "Resource ID of the Front Door endpoint after its domain association."
  type        = string
}
