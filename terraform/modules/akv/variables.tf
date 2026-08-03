variable "key_vault_name" {
  description = "Name of the kv"
  type        = string
}

variable "sku" {
  description = "SKU of the Key Vault (e.g., 'standard' or 'premium')"
  type        = string
}

variable "location" {
  description = "Location of the Key Vault"
  type        = string
}

variable "tenant_id" {
  description = "Tenant ID for the Key Vault"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to deploy the kv to"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the Key Vault"
  type        = map(string)
}

variable "rbac_authorization_enabled" {
  description = "Enable RBAC authorization for the Key Vault"
  type        = bool
}

variable "public_network_access_enabled" {
  description = "Enable public network access for the Key Vault"
  type        = bool
}

variable "soft_delete_retention_days" {
  description = "Number of days to retain deleted items in the Key Vault"
  type        = number
}

variable "purge_protection_enabled" {
  description = "Enable purge protection for the Key Vault"
  type        = bool
}

variable "kv_role_name" {
  description = "Role name for the Key Vault role assignment"
  type        = string
}

variable "kv_role_assignee_id" {
  description = "ID of the user to assign the Key Vault role to"
  type        = string
}