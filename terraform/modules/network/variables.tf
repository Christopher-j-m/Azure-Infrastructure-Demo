# General
variable "location" {
  description = "Location of the network resources"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name where the network ressources will be created"
  type        = string
}

# VNET
variable "vnet_name" {
  description = "Name of the Vnet"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the Vnet"
  type        = list(string)
}

# AKS Subnet
variable "aks_subnet_name" {
  description = "Name of the AKS subnet"
  type        = string
}

variable "aks_subnet_address_prefix" {
  description = "Address prefix for the AKS subnet"
  type        = list(string)
}

# Private Endpoints Subnet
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

# Private Endpoints NSG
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

# DNS Zone links
variable "kv_dns_link_name" {
  description = "Name of the DNS Zone link for Keyvault"
  type        = string
}

variable "sa_dns_link_name" {
  description = "Name of the DNS Zone link for Storage Account"
  type        = string
}

# Optional
variable "tags" {
  description = "Tags for the Vnet & NSG"
  type        = map(string)
  default     = {}
}