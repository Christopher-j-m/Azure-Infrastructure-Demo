# General
subscription_id     = "MY_TOP_SECRET_SUBSCRIPTION"
resource_group_name = "RG-Christopher-Julian-Mueller"
environment         = "dev"

# Network
vnet_name                               = "dev-vnet"
vnet_address_space                      = ["10.0.0.0/16"]
aks_subnet_name                         = "aks-subnet"
aks_subnet_address_prefix               = ["10.0.1.0/24"]
private_endpoints_subnet_name           = "private-endpoints-subnet"
private_endpoints_subnet_address_prefix = ["10.0.2.0/24"]
private_endpoints_subnet_network_policy = "NetworkSecurityGroupEnabled"
private_endpoints_nsg_name              = "pe-nsg"
private_endpoints_nsg_security_rules = [
  {
    name                       = "Allow443VnetInbound"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "VirtualNetwork"
    destination_address_prefix = "VirtualNetwork"
  },
  {
    name                       = "DenyPublicInbound"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "Internet"
    destination_address_prefix = "*"
  }
]

# DNS Links
kv_dns_link_name = "kv-dns-link"
sa_dns_link_name = "sa-dns-link"

# Azure KV
key_vault_name                   = "pd-interview-kv"
kv_sku                           = "standard"
rbac_authorization_enabled       = true
kv_public_network_access_enabled = false
soft_delete_retention_days       = 7
purge_protection_enabled         = false
kv_role_name                     = "Key Vault Secrets Officer"

# Private Endpoints
akv_private_endpoint_name = "akv-priv-endpoint"
sa_private_endpoint_name  = "sa-priv-endpoint"

# Storage Account
storage_account_name             = "pdinterviewsa"
account_tier                     = "Standard"
account_replication_type         = "LRS"
https_traffic_only_enabled       = true
shared_access_key_enabled        = false
sa_public_network_access_enabled = false
allow_nested_items_to_be_public  = false

# AKS
aks_cluster_name             = "dev-aks-cluster"
default_node_pool_node_count = 1
default_node_pool_vm_size    = "standard_b2ls_v2"
aks_to_kv_role_name          = "Key Vault Secrets User"
aks_to_sa_role_name          = "Storage Blob Data Contributor"
aks_service_cidr             = "172.16.0.0/16"
aks_dns_service_ip           = "172.16.0.2"