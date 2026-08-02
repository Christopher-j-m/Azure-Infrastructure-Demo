output "vnet_id" {
  value       = azurerm_virtual_network.this.id
  description = "The id of the created vnet"
}

output "vnet_name" {
  value       = azurerm_virtual_network.this.name
  description = "The name of the created vnet"
}

output "aks_subnet_id" {
  value       = azurerm_subnet.aks_subnet.id
  description = "The id of the AKS subnet"
}

output "private_endpoints_subnet_id" {
  value       = azurerm_subnet.private_endpoints_subnet.id
  description = "The id of the subnet for the private endpoints"
}