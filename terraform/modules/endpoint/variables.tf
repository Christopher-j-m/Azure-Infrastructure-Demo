variable "endpoint_name" {
  description = "Name of the private endpoint"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to deploy the private endpoint to"
  type        = string
}

variable "location" {
  description = "Location for the private endpoint"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet where the private endpoint will be created"
  type        = string
}

variable "tags" {
  description = "Tags for the private endpoint"
  type        = map(string)
}

# Private Service Connection
variable "target_resource_id" {
  description = "The ID of the target resource for the private endpoint (e.g., Key Vault or Storage Account)"
  type        = string
}

variable "target_subresource_name" {
  description = "The name of the subresource for the target resource (e.g., 'vault' for Key Vault, 'blob' for Storage Account)"
  type        = string
}

# Priv. DNS Zone Group
variable "private_dns_zone_ids" {
  description = "List of IDs of the private DNS zones to link with the private endpoint"
  type        = list(string)
}

