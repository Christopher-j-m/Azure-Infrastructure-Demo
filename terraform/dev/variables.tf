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
