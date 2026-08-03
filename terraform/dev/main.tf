locals {
  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

# Networking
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

module "akv" {
  source                        = "../modules/akv"
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  location                      = data.azurerm_resource_group.this.location
  key_vault_name                = var.key_vault_name
  resource_group_name           = var.resource_group_name
  tags                          = local.tags
  sku                           = var.sku
  rbac_authorization_enabled    = var.rbac_authorization_enabled
  public_network_access_enabled = var.public_network_access_enabled
  soft_delete_retention_days    = var.soft_delete_retention_days
  purge_protection_enabled      = var.purge_protection_enabled
  kv_role_name                  = var.kv_role_name
  kv_role_assignee_id           = data.azurerm_client_config.current.object_id
}

module "sa_private_endpoint" {
  source                  = "../modules/endpoint"
  endpoint_name           = var.sa_private_endpoint_name
  resource_group_name     = var.resource_group_name
  location                = data.azurerm_resource_group.this.location
  subnet_id               = module.network.private_endpoints_subnet_id
  target_resource_id      = TODO... 
  target_subresource_name = "blob"
  private_dns_zone_ids    = [module.network.sa_dns_zone_id]
  tags                    = local.tags
}

module "akv_private_endpoint" {
  source                  = "../modules/endpoint"
  endpoint_name           = var.akv_private_endpoint_name
  resource_group_name     = var.resource_group_name
  location                = data.azurerm_resource_group.this.location
  subnet_id               = module.network.private_endpoints_subnet_id
  target_resource_id      = TODO...
  target_subresource_name = "vault"
  private_dns_zone_ids    = [module.network.kv_dns_zone_id]
  tags                    = local.tags
}