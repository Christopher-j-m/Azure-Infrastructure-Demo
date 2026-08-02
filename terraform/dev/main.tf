locals {
  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

## Networking
# VNET
module "network" {
  source                                  = "../modules/network"
  location                                = data.azurerm_resource_group.this.location
  resource_group_name                     = var.resource_group_name
  tags                                    = local.tags
  vnet_name                               = var.vnet_name
  vnet_address_space                      = var.vnet_address_space
  aks_subnet_name                         = var.aks_subnet_name
  aks_subnet_address_prefix               = var.aks_subnet_address_prefix
  private_endpoints_subnet_name           = var.private_endpoints_subnet_name
  private_endpoints_subnet_address_prefix = var.private_endpoints_subnet_address_prefix
  private_endpoints_subnet_network_policy = var.private_endpoints_subnet_network_policy
  private_endpoints_nsg_name              = var.private_endpoints_nsg_name
  private_endpoints_nsg_security_rules    = var.private_endpoints_nsg_security_rules
  kv_dns_link_name                        = var.kv_dns_link_name
  sa_dns_link_name                        = var.sa_dns_link_name
}
