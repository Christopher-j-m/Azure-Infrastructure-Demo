subscription_id     = "84170acc-db68-45b7-aa47-28e273bd86fd"
resource_group_name = "prodyna-rg"
environment         = "dev"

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

kv_dns_link_name = "kv-dns-link"
sa_dns_link_name = "sa-dns-link"

key_vault_name                = "dev-kv1404"
sku                           = "standard"
rbac_authorization_enabled    = true
public_network_access_enabled = false
soft_delete_retention_days    = 7
purge_protection_enabled      = false
kv_role_name                  = "Key Vault Secrets Officer"

akv_private_endpoint_name = "akv_priv_endpoint"
sa_private_endpoint_name  = "sa-priv-endpoint"