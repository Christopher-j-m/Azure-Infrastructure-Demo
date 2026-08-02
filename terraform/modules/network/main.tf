# VNET
resource "azurerm_virtual_network" "this" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.vnet_address_space
  tags                = var.tags
}

# Subnet AKS
resource "azurerm_subnet" "aks_subnet" {
  name                 = var.aks_subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = var.aks_subnet_address_prefix
}

# Subnet for priv. Endpoints
resource "azurerm_subnet" "private_endpoints_subnet" {
  name                              = var.private_endpoints_subnet_name
  resource_group_name               = var.resource_group_name
  virtual_network_name              = azurerm_virtual_network.this.name
  address_prefixes                  = var.private_endpoints_subnet_address_prefix
  private_endpoint_network_policies = var.private_endpoints_subnet_network_policy
}

# NSG for priv. Endpoints
resource "azurerm_network_security_group" "private_endpoints_nsg" {
  name                = var.private_endpoints_nsg_name
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags

  dynamic "security_rule" {
    for_each = var.private_endpoints_nsg_security_rules
    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }
}

# Attach NSG to priv. Endpoints Subnet
resource "azurerm_subnet_network_security_group_association" "private_endpoints_nsg" {
  subnet_id                 = azurerm_subnet.private_endpoints_subnet.id
  network_security_group_id = azurerm_network_security_group.private_endpoints_nsg.id
}

# DNS Zones for Keyvault & Storage Account
resource "azurerm_private_dns_zone" "keyvault" {
  name                = "privatelink.vaultcore.azure.net"
  tags                = var.tags
  resource_group_name = var.resource_group_name
}

resource "azurerm_private_dns_zone" "storage_acc" {
  name                = "privatelink.blob.core.windows.net"
  tags                = var.tags
  resource_group_name = var.resource_group_name
}

# Link DNS Zones to VNET
resource "azurerm_private_dns_zone_virtual_network_link" "keyvault" {
  name                = var.kv_dns_link_name
  tags                = var.tags
  private_dns_zone_id = azurerm_private_dns_zone.keyvault.id
  virtual_network_id  = azurerm_virtual_network.this.id
}

resource "azurerm_private_dns_zone_virtual_network_link" "storage_acc" {
  name                = var.sa_dns_link_name
  tags                = var.tags
  private_dns_zone_id = azurerm_private_dns_zone.storage_acc.id
  virtual_network_id  = azurerm_virtual_network.this.id
}