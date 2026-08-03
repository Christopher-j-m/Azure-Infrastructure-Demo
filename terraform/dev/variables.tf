## General
variable "subscription_id" {
  description = "Subscription where the resources will be created"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to deploy the resources to"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)"
  type        = string
}

## Network
variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
}

variable "aks_subnet_name" {
  description = "Name of the AKS subnet"
  type        = string
}

variable "aks_subnet_address_prefix" {
  description = "Address prefix for the AKS subnet"
  type        = list(string)
}

variable "private_endpoints_subnet_name" {
  description = "Name of the private endpoints subnet"
  type        = string
}

variable "private_endpoints_subnet_address_prefix" {
  description = "Address prefix for the private endpoints subnet"
  type        = list(string)
}

variable "private_endpoints_subnet_network_policy" {
  description = "Set the network policy for the private endpoints subnet (e.g., 'NetworkSecurityGroupEnabled' or 'Disabled')"
  type        = string
}

variable "private_endpoints_nsg_name" {
  description = "Name of the Network Security Group for the private endpoints subnet"
  type        = string
}

variable "private_endpoints_nsg_security_rules" {
  description = "Security rules for the NSG for the private endpoints subnet"
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
}

variable "kv_dns_link_name" {
  description = "Name of the DNS Zone link for Keyvault"
  type        = string
}

variable "sa_dns_link_name" {
  description = "Name of the DNS Zone link for Storage Account"
  type        = string
}

## Key Vault
variable "key_vault_name" {
  description = "Name of the Key Vault"
  type        = string
}

variable "kv_sku" {
  description = "SKU of the Key Vault (e.g., 'standard' or 'premium')"
  type        = string
}

variable "rbac_authorization_enabled" {
  description = "Enable RBAC authorization for the Key Vault"
  type        = bool
}

variable "kv_public_network_access_enabled" {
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

## Private Endpoints
variable "akv_private_endpoint_name" {
  description = "Name of the private endpoint for the Key Vault"
  type        = string
}

variable "sa_private_endpoint_name" {
  description = "Name of the private endpoint for the Storage Account"
  type        = string
}

## Storage Account
variable "storage_account_name" {
  description = "Name of the Storage Account"
  type        = string
}

variable "account_tier" {
  description = "The tier of the storage account (e.g., 'Standard' or 'Premium')"
  type        = string
}

variable "account_replication_type" {
  description = "The replication type of the storage account (e.g., 'LRS', 'GRS', 'RAGRS')"
  type        = string
}

variable "https_traffic_only_enabled" {
  description = "Whether to enable HTTPS traffic only for the Storage Account"
  type        = bool
}

variable "shared_access_key_enabled" {
  description = "Whether to enable shared access keys for the Storage Account"
  type        = bool
}

variable "sa_public_network_access_enabled" {
  description = "Enable public network access for the Key Vault"
  type        = bool
}

variable "allow_nested_items_to_be_public" {
  description = "Whether to allow nested items to be public for the Storage Account"
  type        = bool
}

## AKS
variable "aks_cluster_name" {
  description = "The name of the AKS cluster"
  type        = string
}

variable "default_node_pool_node_count" {
  description = "The number of nodes in the default node pool"
  type        = number
}

variable "default_node_pool_vm_size" {
  description = "The size of the VMs in the default node pool"
  type        = string
}

variable "aks_to_kv_role_name" {
  description = "Role name for the AKS to Key Vault role assignment"
  type        = string
}

variable "aks_to_sa_role_name" {
  description = "Role name for the AKS to Storage Account role assignment"
  type        = string
}

variable "aks_service_cidr" {
  description = "The CIDR for the AKS service network"
  type        = string
}

variable "aks_dns_service_ip" {
  description = "The DNS service IP for the AKS cluster"
  type        = string
}