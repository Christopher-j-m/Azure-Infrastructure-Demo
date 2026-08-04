locals {
  tags = {
    environment = var.environment
    managed_by  = "terraform"
    source      = "https://github.com/Christopher-j-m/Azure-Infrastructure-Demo"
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
  sku                           = var.kv_sku
  rbac_authorization_enabled    = var.rbac_authorization_enabled
  public_network_access_enabled = var.kv_public_network_access_enabled
  soft_delete_retention_days    = var.soft_delete_retention_days
  purge_protection_enabled      = var.purge_protection_enabled
  kv_role_name                  = var.kv_role_name
  kv_role_assignee_id           = data.azurerm_client_config.current.object_id
}

module "storage" {
  source                          = "../modules/storage"
  location                        = data.azurerm_resource_group.this.location
  storage_account_name            = var.storage_account_name
  resource_group_name             = var.resource_group_name
  account_tier                    = var.account_tier
  account_replication_type        = var.account_replication_type
  tags                            = local.tags
  https_traffic_only_enabled      = var.https_traffic_only_enabled
  shared_access_key_enabled       = var.shared_access_key_enabled
  public_network_access_enabled   = var.sa_public_network_access_enabled
  allow_nested_items_to_be_public = var.allow_nested_items_to_be_public
}

module "aks" {
  source                       = "../modules/aks"
  location                     = data.azurerm_resource_group.this.location
  cluster_name                 = var.aks_cluster_name
  resource_group_name          = var.resource_group_name
  tags                         = local.tags
  default_node_pool_node_count = var.default_node_pool_node_count
  default_node_pool_vm_size    = var.default_node_pool_vm_size
  aks_subnet_id                = module.network.aks_subnet_id
  service_cidr                 = var.aks_service_cidr
  dns_service_ip               = var.aks_dns_service_ip
}

resource "azurerm_role_assignment" "aks_to_kv" {
  scope                = module.akv.key_vault_id
  role_definition_name = var.aks_to_kv_role_name
  principal_id         = module.aks.kubelet_identity_object_id
}

resource "azurerm_role_assignment" "aks_to_sa" {
  scope                = module.storage.storage_account_id
  role_definition_name = var.aks_to_sa_role_name
  principal_id         = module.aks.kubelet_identity_object_id
}

module "sa_private_endpoint" {
  source                  = "../modules/endpoint"
  endpoint_name           = var.sa_private_endpoint_name
  resource_group_name     = var.resource_group_name
  location                = data.azurerm_resource_group.this.location
  subnet_id               = module.network.private_endpoints_subnet_id
  target_resource_id      = module.storage.storage_account_id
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
  target_resource_id      = module.akv.key_vault_id
  target_subresource_name = "vault"
  private_dns_zone_ids    = [module.network.kv_dns_zone_id]
  tags                    = local.tags
}
