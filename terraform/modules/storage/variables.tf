variable "storage_account_name" {
  description = "The name of the storage account"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "location" {
  description = "The location of the storage account"
  type        = string
}

variable "account_tier" {
  description = "The tier of the storage account"
  type        = string
}

variable "account_replication_type" {
  description = "The replication type of the storage account"
  type        = string
}

variable "tags" {
  description = "The tags for the storage account"
  type        = map(string)
}

variable "https_traffic_only_enabled" {
  description = "Whether to enable HTTPS traffic only"
  type        = bool
}

variable "shared_access_key_enabled" {
  description = "Whether to enable shared access keys"
  type        = bool
}

variable "public_network_access_enabled" {
  description = "Whether to enable public network access"
  type        = bool
}

variable "allow_nested_items_to_be_public" {
  description = "Whether to allow nested items to be public"
  type        = bool
}